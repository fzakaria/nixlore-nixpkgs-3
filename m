From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pfix-srsd: add module
Date: Sun, 17 Sep 2017 09:34:04 +0000
Message-ID: <29452.rc139306087@nixpkgs.nixlore.dev>
In-Reply-To: <29452.patch.0ece5fc50933@nixpkgs.nixlore.dev>
References: <29452@nixpkgs.nixlore.dev> <29452.patch.0ece5fc50933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29452#discussion_r139306087
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/pfix-srsd.nix b/nixos/modules/services/mail/pfix-srsd.nix
> @@ -0,0 +1,53 @@
> [...]
> +      };
> +
> +      domain = mkOption {
> +        description = "The domain for which to enable srs";
> +      };
> +
> +      secret = mkOption {
> +        description = "The secret data used to encode the SRS address";

How important is it that this remains secret? If at all, consider not copying it into the store.
