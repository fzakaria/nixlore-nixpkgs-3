From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kdeconnect: Added programs.kdeconnect option
Date: Sun, 21 Mar 2021 08:55:56 +0000
Message-ID: <63899.rc598245312@nixpkgs.nixlore.dev>
In-Reply-To: <63899.patch.42af3b3ab733@nixpkgs.nixlore.dev>
References: <63899@nixpkgs.nixlore.dev> <63899.patch.42af3b3ab733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63899#discussion_r598245312
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/kdeconnect.nix b/nixos/modules/programs/kdeconnect.nix
> @@ -0,0 +1,29 @@
> [...]
> +      kdeconnect.Note that it will open the TCP and UDP port from
> +      1714 to 1764 as they are needed for its correct working
> +    '';
> +    package = mkOption {
> +      default = pkgs.kdeconnect;
> +      defaultText = "pkgs.kdeconnect";
> +      type = types.package;
> +      description = ''

Could you add please:

```suggestion
      example = literalExample "pkgs.gnomeExtensions.gsconnect";
      description = ''
```
