From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add networkd notify
Date: Tue, 03 Jan 2017 13:39:25 +0000
Message-ID: <21593.rc94405783@nixpkgs.nixlore.dev>
In-Reply-To: <21593.patch.cb09e1849237@nixpkgs.nixlore.dev>
References: <21593@nixpkgs.nixlore.dev> <21593.patch.cb09e1849237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21593#discussion_r94405783
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/networdk-notify/default.nix b/pkgs/applications/misc/networdk-notify/default.nix
> @@ -16,6 +16,7 @@ pythonPackages.buildPythonPackage rec {
>    phases = [ "unpackPhase" "installPhase" ];
>  
>    installPhase = ''
> +    mkdir -p $out/bin/
>      install -m755 networkd-notify $out/bin/networkd-notify

you can also use "-D" for install instead of the "mkdir".
