From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shorewall: init at 5.2.3.3
Date: Sun, 21 Jul 2019 19:15:33 +0000
Message-ID: <46131.rc305631841@nixpkgs.nixlore.dev>
In-Reply-To: <46131.rc230562537@nixpkgs.nixlore.dev>
References: <46131@nixpkgs.nixlore.dev> <46131.rc230562537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46131#discussion_r305631841
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/shorewall.nix b/nixos/modules/services/networking/shorewall.nix
> @@ -0,0 +1,71 @@
> [...]
> +  options = {
> +    services.shorewall = {
> +      enable = lib.mkOption {
> +        type        = types.bool;
> +        default     = false;
> +        description = ''
> +          Whether to enable Shorewall Firewall.
> +          *Warning*: Enabling this service WILL disable the existing NixOS

Actually, there is a `warning` element in docbook, which renders with a nice yellow box :)
```xml
<warning>
 <para>
  Enabling this service ...
 </para>
</warning>
