From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/auditd: init at 2.7.6
Date: Sun, 09 Jul 2017 15:49:32 +0000
Message-ID: <27261.rc126308396@nixpkgs.nixlore.dev>
In-Reply-To: <27261.patch.70b9d8a39ae7@nixpkgs.nixlore.dev>
References: <27261@nixpkgs.nixlore.dev> <27261.patch.70b9d8a39ae7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27261#discussion_r126308396
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/auditd.nix b/nixos/modules/security/auditd.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +let
> +  cfg = config.security.auditd;
> +in {
> +  options = {
> +    security.auditd = {
> +      enable = mkOption {
> +        type        = types.enum [ false true ];

`types.bool` is more appropriate here.
