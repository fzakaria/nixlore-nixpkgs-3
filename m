From: "maurer" <maurer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add BAP to nixpkgs
Date: Thu, 06 Apr 2017 21:58:20 +0000
Message-ID: <24586.c292336297@nixpkgs.nixlore.dev>
In-Reply-To: <24586@nixpkgs.nixlore.dev>
References: <24586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24586#issuecomment-292336297
X-GitHub-Login: maurer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vgbl Those are bugs, but those aren't bugs in bap. The missing `-lssh` is due to a bug in the `ocurl` nix file, and [ppx_jane](http://opam.ocaml.org/packages/ppx_jane/ppx_jane.113.33.03/) has a version that works with 4.02.3 exactly (the 133.33.x series) and another version that works exclusively with 4.03+ (v0.9.0).

tl;dr

* `-lssh` is a bug in ocurl packaging
* 4.03 support is dependent on someone getting `ppx_jane` using a supported version for 4.03+

If I find some time I can try to fix this, but it seems to make more sense to do the `ppx_jane` upgrade when we switch our default compiler 4.03 rather than having to do split packages again.
