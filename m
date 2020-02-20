From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nginx: Fix ETag patch to ignore realpath(3) error
Date: Thu, 20 Feb 2020 22:12:38 +0000
Message-ID: <80671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80671
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While our ETag patch works pretty fine if it comes to serving data off store paths, it unfortunately broke something that might be a bit more common, namely when using regexes to extract path components of location directives for example.

Recently, @devhell has reported a bug with a nginx location directive like this:

```nginx
location ~^/\~([a-z0-9_]+)(/.*)?$" {
  alias /home/$1/public_html$2;
}
```

While this might look harmless at first glance, it does however cause issues with our ETag patch. The alias directive gets broken up by nginx like this:

```
*2 http script copy: "/home/"
*2 http script capture: "foo"
*2 http script copy: "/public_html/"
*2 http script capture: "bar.txt"
```

In our patch however, we use `realpath(3)` to get the canonicalised path from `ngx_http_core_loc_conf_s.root`, which returns the *configured* value from the root or alias directive. So in the example above, `realpath(3)` boils down to the following syscalls:

```strace
lstat("/home", {st_mode=S_IFDIR|0755, st_size=4096, ...}) = 0
lstat("/home/$1", 0x7ffd08da6f60) = -1 ENOENT (No such file or directory)
```

During my [review](https://github.com/NixOS/nixpkgs/pull/48337) of the initial patch, I didn't actually notice that what we're doing here is returning `NGX_ERROR` if the `realpath(3)` call fails, which in turn causes an HTTP 500 error.

Since our patch actually made the canonicalisation (and thus additional syscalls) necessary, we really shouldn't introduce an additional error, so let's - at least for now - silently skip return value if `realpath(3)` has failed.

However since we're using the unaltered root from the config we have another issue, consider a root like `/nix/store/...-abcde/$1`:

Calling realpath(3) on this path will fail (except if there's a file called `$1` of course), so even this fix is not enough because it results in the `ETag` not being set to the store path hash.

While this is very ugly and we should fix this very soon, it's not as serious as getting HTTP 500 errors for serving static files.

I added a small NixOS VM test, which uses the example above as a regression test.

It seems that my memory is failing me these days, since apparently I **knew** about this issue, since when digging for existing issues in nixpkgs I found [this](https://github.com/NixOS/nixpkgs/pull/66532) similar pull request which I even reviewed :man_facepalming:

However, since the comments weren't addressed and the author hasn't responded to the pull request, I decided to open a follow-up pull request.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/80671
base-commit: 143a1305eb37efe92a0283171b18baa3a5b62df0
