From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/home-assistant: fix bug causing config file not to be written (including `http.server_port`)
Date: Wed, 16 Dec 2020 21:00:36 +0000
Message-ID: <82480.rc544619689@nixpkgs.nixlore.dev>
In-Reply-To: <82480.patch.aa25cf7517fb@nixpkgs.nixlore.dev>
References: <82480@nixpkgs.nixlore.dev> <82480.patch.aa25cf7517fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82480#discussion_r544619689
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/home-assistant-config.nix b/nixos/tests/home-assistant-config.nix
> @@ -0,0 +1,65 @@
> [...]
> +
> +    hassTimeZone = mkHass {
> +      machineAttrs = { time.timeZone = "UTC"; };
> +    };
> +
> +    hassNoDefault = mkHass {
> +      hassAttrs = { applyDefaultConfig = false; };
> +    };

I don't think we are going to need all those tests. They don't test much but still needs to be maintained and they are expensive to evaluate. It would be fine if they only would generate the configuration but they spawn actual VMs.
