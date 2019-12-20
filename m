From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add NixOS module: xidlehook
Date: Fri, 20 Dec 2019 12:28:35 +0000
Message-ID: <76063.rc360352666@nixpkgs.nixlore.dev>
In-Reply-To: <76063.patch.d7a0d87f7e0d@nixpkgs.nixlore.dev>
References: <76063@nixpkgs.nixlore.dev> <76063.patch.d7a0d87f7e0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76063#discussion_r360352666
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/xidlehook.nix b/nixos/modules/services/x11/xidlehook.nix
> @@ -0,0 +1,225 @@
> [...]
> +      };
> +    };
> +
> +    assertions = optionals cfg.enable (map (timer: {
> +      assertion = builtins.substring 0 1 timer.command == "/";
> +      message = "Please specify canonical paths for `services.xserver.xidlehook.timers` commands";
> +    }) cfg.timers) ++ (map (timer: {
> +      assertion = (timer.canceller or "") != "" -> builtins.substring 0 1 timer.command == "/";

Shouldn't this be `timer.canceller`?

And this shouldn't be necessary if you set the type of `canceller` to `nullOr path`. Same for the other options, specifying the `path` type automatically ensures an initial `/`
