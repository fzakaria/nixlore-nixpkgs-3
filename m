From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/haproxy: add reloading support, use upstream service hardening
Date: Sat, 23 May 2020 00:13:56 +0000
Message-ID: <88434.rc429494725@nixpkgs.nixlore.dev>
In-Reply-To: <88434.rc429117367@nixpkgs.nixlore.dev>
References: <88434@nixpkgs.nixlore.dev> <88434.rc429117367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88434#discussion_r429494725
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

@pstch thanks for mentioning that. I'll have to review some scripts as I was under a different impression.
