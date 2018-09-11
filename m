From: "stesie" <stesie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linphone: enable gtk ui
Date: Tue, 11 Sep 2018 15:33:05 +0000
Message-ID: <46523.c420316654@nixpkgs.nixlore.dev>
In-Reply-To: <46523@nixpkgs.nixlore.dev>
References: <46523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46523#issuecomment-420316654
X-GitHub-Login: stesie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change indeed increases the closure size (by roughly 3MB):

```
$ nix path-info -S /nix/store/3cdpaigzk2dlngmd2mjk13fl0nds4ij2-linphone-3.12.0
/nix/store/3cdpaigzk2dlngmd2mjk13fl0nds4ij2-linphone-3.12.0	  829181032
$ nix path-info -S /nix/store/b92zfm3qqxjhqcqm298j92zjg7qq7jyp-linphone-3.12.0
/nix/store/b92zfm3qqxjhqcqm298j92zjg7qq7jyp-linphone-3.12.0	  832354528
```

... I've just added a `withGui` option defaulting to `true`, that allows to disable it
