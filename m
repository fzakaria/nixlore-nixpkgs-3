From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/unifi: add test and additional config options [WIP]
Date: Thu, 20 May 2021 09:35:43 +0000
Message-ID: <68884.rc635938134@nixpkgs.nixlore.dev>
In-Reply-To: <68884.patch.71080dfeb4a4@nixpkgs.nixlore.dev>
References: <68884@nixpkgs.nixlore.dev> <68884.patch.71080dfeb4a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68884#discussion_r635938134
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/unifi.nix b/nixos/modules/services/networking/unifi.nix
> @@ -110,27 +118,77 @@ in
> [...]
> -        8080  # Port for UAP to inform controller.
> -        8880  # Port for HTTP portal redirect, if guest portal is enabled.
> -        8843  # Port for HTTPS portal redirect, ditto.
> -        6789  # Port for UniFi mobile speed test.
> +        cfg.httpPort  # Port for UAP to inform controller.
> +        cfg.httpsPort # Port for controller UI/API.
> +        8880          # Port for HTTP portal redirect, if guest portal is enabled.
> +        8843          # Port for HTTPS portal redirect, ditto.

We should introduce config options for `portal.http.port` and `portal.https.port` as well.
