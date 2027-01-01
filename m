From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] atlauncher: 3.4.43.1 -> 3.4.44.0
Date: Fri, 01 Jan 2027 06:10:03 +0000
Message-ID: <609807.rc5115011120@nixpkgs.nixlore.dev>
In-Reply-To: <609807.patch.a8107eff1eda@nixpkgs.nixlore.dev>
References: <609807@nixpkgs.nixlore.dev> <609807.patch.a8107eff1eda@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609807#discussion_r5115011120
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270101061003.0h51oqnxvKFRpVRmzhaCF7CoFzDgSRNx6c3fzR8yZbI@z>

> diff --git a/pkgs/by-name/at/atlauncher/package.nix b/pkgs/by-name/at/atlauncher/package.nix
> @@ -121,6 +123,11 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>        install -D -m444 ${packagingDir}/atlauncher.svg -t $out/share/icons/hicolor/scalable/apps
>      '';
>  
> +  passthru.updateScript = writeShellScript "update-atlauncher" ''
> +    ${lib.getExe nix-update} atlauncher
> +    $(nix-build -A atlauncher.mitmCache.updateScript --no-out-link)

I'm surprised `nix-update-script` doesn't already handle this case?
