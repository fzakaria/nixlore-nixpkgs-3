From: "disassembler" <disassembler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] airsonic: init at 10.0.0
Date: Wed, 23 Aug 2017 12:31:13 +0000
Message-ID: <28476.rc134737551@nixpkgs.nixlore.dev>
In-Reply-To: <28476.rc134567416@nixpkgs.nixlore.dev>
References: <28476@nixpkgs.nixlore.dev> <28476.rc134567416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28476#discussion_r134737551
X-GitHub-Login: disassembler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/airsonic.nix b/nixos/modules/services/misc/airsonic.nix
> @@ -0,0 +1,119 @@
> [...]
> +          The directory where Airsonic will create files.
> +          Make sure it is writable.
> +        '';
> +      };
> +
> +      listenAddress = mkOption {
> +        type = types.string;
> +        default = "0.0.0.0";

Agreed, security issue here, switched to 127.0.0.1.
