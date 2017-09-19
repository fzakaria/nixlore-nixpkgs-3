From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] alacritty: Install desktop icon
Date: Tue, 19 Sep 2017 20:47:52 +0000
Message-ID: <29572.rc139813424@nixpkgs.nixlore.dev>
In-Reply-To: <29572.patch.5052909e533a@nixpkgs.nixlore.dev>
References: <29572@nixpkgs.nixlore.dev> <29572.patch.5052909e533a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29572#discussion_r139813424
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/alacritty/default.nix b/pkgs/applications/misc/alacritty/default.nix
> @@ -47,16 +47,27 @@ buildRustPackage rec {
> [...]
>    patchPhase = ''
> +    runHook prePatch
> +
>      substituteInPlace copypasta/src/x11.rs \
>        --replace Command::new\(\"xclip\"\) Command::new\(\"${xclip}/bin/xclip\"\)
> +
> +    runHook postPatch
>    '';

I would also put this command into `postPatch` so `patches = []` still works.
