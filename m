From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kdeconnect: Added programs.kdeconnect option
Date: Tue, 20 Apr 2021 20:17:05 +0000
Message-ID: <63899.rc617003574@nixpkgs.nixlore.dev>
In-Reply-To: <63899.rc598245312@nixpkgs.nixlore.dev>
References: <63899@nixpkgs.nixlore.dev> <63899.rc598245312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63899#discussion_r617003574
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

I still think we should use `gsconnect` as the package default option if gnome is used.
