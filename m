From: "other-mickk" <other-mickk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: virtualenvwrapper hurts the $PATH
Date: Thu, 20 Jul 2017 23:45:06 +0000
Message-ID: <26982.c316861003@nixpkgs.nixlore.dev>
In-Reply-To: <26982@nixpkgs.nixlore.dev>
References: <26982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26982#issuecomment-316861003
X-GitHub-Login: other-mickk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for my late response, I was not available the past couple of weeks.

I tried the fix and that does look like a happier `$PATH` on my end, thanks! As a nitpick (and keeping in mind that ultimately I don’t know what the wrapper should be doing), this bit is unconditionally setting the path:

```bash
export PATH="${python}/bin:\$PATH"
```

That means if I re-enable my OMZ plugin, subshells typically will get duplicate path entries (including those started by a `nix-shell` without the `--pure` argument). Fortunately that's relatively harmless, but I’d rather mention it in this discussion in case someone stumble their way here via a web search.

(There are ways to conditionally set the path, but those I know rely on double bracket syntax e.g.:

```bash
if [[ \$PATH: == "${python}"/bin:* ]]; then
```

I don’t think it’s appropriate considering `virtualenvwrapper.sh` is meant to be [cross-shell compatible](http://virtualenvwrapper.readthedocs.io/en/latest/install.html#supported-shells). As a point of reference, it does not use that syntax itself.)
