From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos ddclient: support multiple domains and run via systemd timer
Date: Tue, 13 Mar 2018 07:06:04 +0000
Message-ID: <36864.rc174031692@nixpkgs.nixlore.dev>
In-Reply-To: <36864.patch.642c8a8d8dae@nixpkgs.nixlore.dev>
References: <36864@nixpkgs.nixlore.dev> <36864.patch.642c8a8d8dae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36864#discussion_r174031692
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/ddclient/default.nix b/pkgs/tools/networking/ddclient/default.nix
> @@ -25,7 +26,12 @@ buildPerlPackage rec {
>    '';
>  
>    installPhase = ''
> +    runHook preInstall

Perhaps it's better to change installPhase to postInstall, so the hooks don't have to be invoked manually?
