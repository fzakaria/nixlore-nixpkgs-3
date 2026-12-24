From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rust: 1.100.0 -> 1.101.0
Date: Thu, 24 Dec 2026 06:07:29 +0000
Message-ID: <606683.rc5042857700@nixpkgs.nixlore.dev>
In-Reply-To: <606683.patch.ed002d76154a@nixpkgs.nixlore.dev>
References: <606683@nixpkgs.nixlore.dev> <606683.patch.ed002d76154a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606683#discussion_r5042857700
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224060729.ydShPdkP8XeKDYqUp9pY6l3AHdvMAZP-a2aU996SbUQ@z>

> diff --git a/pkgs/development/compilers/rust/cargo.nix b/pkgs/development/compilers/rust/cargo.nix
> @@ -70,7 +71,7 @@ rustPlatform.buildRustPackage.override
>      };
>  
>      postInstall = ''
> -      wrapProgram "$out/bin/cargo" --suffix PATH : "${rustc}/bin"
> +      wrapProgram "$out/bin/cargo" --suffix PATH : ${lib.escapeShellArg (lib.makeBinPath [ rustc gitMinimal ])}

Really not sure about this from a purity standpoint, at least for within package builds (for users, idc) -- I kind of doubt we'll need to be using this feature of Cargo within package builds, and *maybe* it's fine to just rely on the ambient stuff here?
