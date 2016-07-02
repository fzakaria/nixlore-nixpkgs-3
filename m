From: "DavidEGrayson" <DavidEGrayson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-prefetch-git: include date in standard output
Date: Sat, 02 Jul 2016 19:51:56 +0000
Message-ID: <16663.c230118958@nixpkgs.nixlore.dev>
In-Reply-To: <16663@nixpkgs.nixlore.dev>
References: <16663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16663#issuecomment-230118958
X-GitHub-Login: DavidEGrayson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upon looking into it further, I think no one is actually using [update-upstream-data.sh](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/upstream-updater/update-upstream-data.sh) to update git repositories, and the parsing is already broken.  It's using `tail -2` to get the last two lines of output from nix-prefetch-git.  It expects those lines to have the `rev` and `hash` in them but those last two lines will actually be something like:

```
  "sha256": "008xwkjfsv3rj50x9fqj0vvggl1zwrbqh7bkvnga94krmij63hib"
}
```

I don't really want to update that script if no one is using it and it's already broken.  Also, I couldn't find documentation or examples of how to use it to update git information.

I'm pinging @7c6f434c because he wrote `update-upstream-data.sh` and still is an active contributor to this project, but I think it's OK to proceed without worrying about that script.

I'll update the pull request with @zimbatm's other suggestions.
