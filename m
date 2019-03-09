From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Typed `nixpkgs.config` with Gentoo-like use-flags
Date: Sat, 09 Mar 2019 13:35:43 +0000
Message-ID: <56227.c471177520@nixpkgs.nixlore.dev>
In-Reply-To: <56227@nixpkgs.nixlore.dev>
References: <56227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56227#issuecomment-471177520
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pushed the marriage here, please review. What to pay attention to:

- types in `config.nix`, especially the ones for `*packageOverrides`, I think they are correct, but I might have missed something,
- do commit messages make sense?

If the current state makes sense then I'll make a separate PR out of it, this PR will continue on top of this with use-flags after I solve the `platform` issue.

@danbst

> I'm fine with exporting `localSystem` and `crossSystem` to `config`, but overriding those in `config`... Not sure it is worth it.
> If smbd will ever want to `config.localSystem != config.crossSystem` we can instead export `isCrossBuild` for this usecase.

Well, I agree, but see the block with `platform = null` in `pkgs/top-level/default.nix`.
`config` can override `localSystem` on master, things would be much simpler if this were not the case.

/cc @Ericson2314 on that point
