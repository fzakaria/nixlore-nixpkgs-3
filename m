From: "edef1c" <edef1c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/gerrit: init
Date: Mon, 09 Mar 2020 12:25:56 +0000
Message-ID: <82137.rc389627492@nixpkgs.nixlore.dev>
In-Reply-To: <82137.rc389621535@nixpkgs.nixlore.dev>
References: <82137@nixpkgs.nixlore.dev> <82137.rc389621535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82137#discussion_r389627492
X-GitHub-Login: edef1c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gerrit.nix b/nixos/modules/services/misc/gerrit.nix
> @@ -0,0 +1,158 @@
> [...]
> +
> +    services.gerrit.settings = {
> +      gerrit = {
> +        inherit (cfg) basePath canonicalWebUrl;
> +      };
> +      httpd.inheritChannel = "true";
> +      # TODO(edef): support SSH properly
> +      sshd.listenAddress = "off";

I'm not sure how much to integrate host key generation, and it's not particularly usable for me (the underlying SSH implementation lacks support for certificate keys), so I have no strong interest in debugging it. We should probably enable `WantedBy=multi-user.target` if SSH is enabled.
