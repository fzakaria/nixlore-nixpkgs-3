From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/orangefs: init at 2.9.7, add modules and test
Date: Wed, 25 Sep 2019 12:18:36 +0000
Message-ID: <67591.rc328087622@nixpkgs.nixlore.dev>
In-Reply-To: <67591.rc327439369@nixpkgs.nixlore.dev>
References: <67591@nixpkgs.nixlore.dev> <67591.rc327439369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67591#discussion_r328087622
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/orangefs/server.nix b/nixos/modules/services/network-filesystems/orangefs/server.nix
> @@ -0,0 +1,225 @@
> [...]
> +        type = types.str;
> +        default = "bmi_tcp";
> +        example = "bmi_tcp,bmi_ib";
> +        description = "List of BMI modules to load.";
> +      };
> +
> +      extraConfDefaults = mkOption {
> +        type = types.str;

Thanks! Good point. I overlooked that feature.
