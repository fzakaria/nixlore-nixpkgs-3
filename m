From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/networking: add hostname to /etc/hosts by default
Date: Tue, 06 Mar 2018 00:34:15 +0000
Message-ID: <36261.rc172376492@nixpkgs.nixlore.dev>
In-Reply-To: <36261.patch.8d1b1af439ae@nixpkgs.nixlore.dev>
References: <36261@nixpkgs.nixlore.dev> <36261.patch.8d1b1af439ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36261#discussion_r172376492
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/networking.nix b/nixos/modules/config/networking.nix
> @@ -213,6 +221,12 @@ in
>                otherHosts = allToString ( removeAttrs cfg.hosts [ "127.0.0.1" "::1" ]);
>            in
>            ''
> +            ${optionalString cfg.hostnameInHosts ''
> +              127.0.1.1 ${cfg.hostName}

Note that it can be empty: https://github.com/NixOS/nixpkgs/blob/release-17.09/nixos/modules/tasks/network-interfaces.nix#L326-L327
