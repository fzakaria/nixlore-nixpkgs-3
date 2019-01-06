From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git, gitweb: Fix git-instaweb
Date: Sun, 06 Jan 2019 12:21:14 +0000
Message-ID: <53494.c451737419@nixpkgs.nixlore.dev>
In-Reply-To: <53494@nixpkgs.nixlore.dev>
References: <53494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53494#issuecomment-451737419
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, ok, never mind. Skipped tests and it doesn’t work:

```
patching script interpreter paths in /nix/store/...-git-2.19.2-gitweb
cycle detected in the references of '/nix/store/...-git-2.19.2-gitweb' from '/nix/store/...-git-2.19.2'
error: build of '/nix/store/...-git-2.19.2.drv' failed
```

Not sure what to do now. Probably unsplit `git` and `git.gitweb`? 🤔  @gnidorah
