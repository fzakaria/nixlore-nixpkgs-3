From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix virtualType for network-interfaces-scripted
Date: Thu, 01 Feb 2018 09:00:27 +0000
Message-ID: <34442.rc165291572@nixpkgs.nixlore.dev>
In-Reply-To: <34442.rc165290523@nixpkgs.nixlore.dev>
References: <34442@nixpkgs.nixlore.dev> <34442.rc165290523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34442#discussion_r165291572
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/networking.nix b/nixos/tests/networking.nix
> @@ -433,6 +433,49 @@ let
> [...]
> +
> +        # Test interfaces set up
> +        my $list = $machine->succeed("ip tuntap list | sort");
> +        "$list" eq "$targetList" or die(
> +          "The list of virtual interfaces does not match the expected one:\n",
> +          "Result:\n", "$list\n",
> +          "Expected:\n", "$targetList\n"
> +        );

This ways it also checks the type and owner of the interface are set correctly.
