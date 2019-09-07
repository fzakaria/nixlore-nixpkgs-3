From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/orangefs: init at 2.9.7, add modules and test
Date: Sat, 07 Sep 2019 16:37:04 +0000
Message-ID: <67591.rc321975450@nixpkgs.nixlore.dev>
In-Reply-To: <67591.patch.8b4ce06e63eb@nixpkgs.nixlore.dev>
References: <67591@nixpkgs.nixlore.dev> <67591.patch.8b4ce06e63eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67591#discussion_r321975450
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/orangefs/server.nix b/nixos/modules/services/network-filesystems/orangefs/server.nix
> @@ -0,0 +1,222 @@
> [...]
> +        example = "bmi_tcp,bmi_ib";
> +        description = "List of BMI modules to load.";
> +      };
> +
> +      extraConfDefaults = mkOption {
> +        type = types.str;
> +        default = "";
> +        description = "Extra config for <Defaults> section.";

Docs fail to build with this... I think `<Defaults>` needs some escaping, but don't know docbook well enough (or at all O:)) to suggest a fix, maybe other modules demonstrate how to do this?

Same goes for other descriptions with xml-esque tags in the string.
