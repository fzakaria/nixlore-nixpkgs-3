From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shorewall: init at 5.2.3.3
Date: Sat, 03 Nov 2018 17:52:10 +0000
Message-ID: <46131.rc230562537@nixpkgs.nixlore.dev>
In-Reply-To: <46131.patch.56a73dfb35f5@nixpkgs.nixlore.dev>
References: <46131@nixpkgs.nixlore.dev> <46131.patch.56a73dfb35f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46131#discussion_r230562537
X-GitHub-Login: c0bw3b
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

```suggestion
          WARNING: Enabling this service WILL disable the existing NixOS
```

The `*Text*` does not render so great [on website](https://nixos.org/nixos/options.html#services.ferm.enable) or in CLI
