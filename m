From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/haproxy: add reloading support, use upstream service hardening
Date: Fri, 22 May 2020 08:36:42 +0000
Message-ID: <88434.rc429117367@nixpkgs.nixlore.dev>
In-Reply-To: <88434.patch.c784d3ab76e8@nixpkgs.nixlore.dev>
References: <88434@nixpkgs.nixlore.dev> <88434.patch.c784d3ab76e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88434#discussion_r429117367
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/haproxy.nix b/nixos/modules/services/networking/haproxy.nix
> @@ -60,15 +60,31 @@ with lib;
>        description = "HAProxy";
>        after = [ "network.target" ];
>        wantedBy = [ "multi-user.target" ];
> +      reloadIfChanged = true;

I'm not sure you actual want this... I'm under the impression if a CVE were reported and fixed then you updated your OS the service would continue to run with the existing vulnerable binary. A manual stop and start would be required to get the newly patched binary.
