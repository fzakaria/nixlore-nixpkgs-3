From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel-watcher: 0.5.0 -> 0.9.0
Date: Tue, 25 Dec 2018 01:03:19 +0000
Message-ID: <51723.c449782263@nixpkgs.nixlore.dev>
In-Reply-To: <51723@nixpkgs.nixlore.dev>
References: <51723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51723#issuecomment-449782263
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got

```
fixed-output derivation produced path '/nix/store/jcnzfn13w02jn3lbf08pzq68jjz5grv7-bazel-watcher-0.9.0-deps' with sha256 hash '0239h6z605npjv8kpw3h3jkc0zlvbpvrr4xm30dvr9n5s9piqlnq' instead of the expected hash '11pimgaxfx0p003zdxjx9fc9whgxh7qmycihakki4hm2n9ys22fq'
```

I think the `buildBazelPackage` needs to be adjusted again. I uploaded /nix/store/jcnzfn13w02jn3lbf08pzq68jjz5grv7-bazel-watcher-0.9.0-deps [here](http://s000.tinyupload.com/index.php?file_id=06863169693901591115), can you compare the files with your version and adjust `buildBazelPackage` to remove those differences? See 86a5535b2fdb6fbb88ca83ba9d83851269241927 for my latest attempt at removing those differences.
