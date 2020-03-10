From: "poscat0x04" <poscat0x04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ats-format: Unbreak by disabling manpage generation
Date: Tue, 10 Mar 2020 11:05:39 +0000
Message-ID: <82226.rc390239578@nixpkgs.nixlore.dev>
In-Reply-To: <82226.rc390183269@nixpkgs.nixlore.dev>
References: <82226@nixpkgs.nixlore.dev> <82226.rc390183269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82226#discussion_r390239578
X-GitHub-Login: poscat0x04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/patches/ats-format.patch b/pkgs/development/haskell-modules/patches/ats-format.patch
> @@ -0,0 +1,21 @@
> +diff --git a/Setup.hs b/Setup.hs

Hmm, it seems that the cabal file is read after Setup.hs is being compiled so the CPP options are being ignored. Is it possible to let nix pass additional arguments (-optP) to `runghc`?
