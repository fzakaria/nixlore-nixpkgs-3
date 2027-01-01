From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] atlauncher: 3.4.43.1 -> 3.4.44.0
Date: Fri, 01 Jan 2027 11:28:10 +0000
Message-ID: <609807.rc5116295316@nixpkgs.nixlore.dev>
In-Reply-To: <609807.rc5115011120@nixpkgs.nixlore.dev>
References: <609807@nixpkgs.nixlore.dev> <609807.rc5115011120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609807#discussion_r5116295316
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270101112810.YxoHlzOE-RMbZou82oSQe2Zm689dRpcd6SIyY94f0FI@z>

> diff --git a/pkgs/by-name/at/atlauncher/package.nix b/pkgs/by-name/at/atlauncher/package.nix
> @@ -121,6 +123,11 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>        install -D -m444 ${packagingDir}/atlauncher.svg -t $out/share/icons/hicolor/scalable/apps
>      '';
>  
> +  passthru.updateScript = writeShellScript "update-atlauncher" ''
> +    ${lib.getExe nix-update} atlauncher
> +    $(nix-build -A atlauncher.mitmCache.updateScript --no-out-link)

You are right, it does handle that now! Tested and it worked just fine. Done, thanks! :)
