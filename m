From: "strager" <strager@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Twitch-Chat-Downloader: init with dependencies
Date: Thu, 21 Nov 2019 05:01:51 +0000
Message-ID: <71166.rc348896934@nixpkgs.nixlore.dev>
In-Reply-To: <71166.rc348629395@nixpkgs.nixlore.dev>
References: <71166@nixpkgs.nixlore.dev> <71166.rc348629395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71166#discussion_r348896934
X-GitHub-Login: strager
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/twitch-chat-downloader/default.nix b/pkgs/tools/networking/twitch-chat-downloader/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    pytz
> +    requests
> +    twitch-python
> +  ];
> +
> +  # Twitch-Chat-Download has no tests at all. Sanity check the command manually.
> +  checkPhase = ''
> +    "$out"/bin/tcd --help >/dev/null || exit 1

Thanks for pointing this out. For some reason, I assumed `-e` was not in effect.
