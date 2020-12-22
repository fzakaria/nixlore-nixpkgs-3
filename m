From: "matt-snider" <matt-snider@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/home-assistant: fix bug causing config file not to be written (including `http.server_port`)
Date: Tue, 22 Dec 2020 21:07:23 +0000
Message-ID: <82480.rc547507922@nixpkgs.nixlore.dev>
In-Reply-To: <82480.rc544619689@nixpkgs.nixlore.dev>
References: <82480@nixpkgs.nixlore.dev> <82480.rc544619689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82480#discussion_r547507922
X-GitHub-Login: matt-snider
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

Hey @Mic92 thanks for the feedback. This was my feeling as well, but I wasn't sure how to do unit tests in Nix. Perhaps I just missed some examples or documentation. Is there anything you could point me to that might help?
