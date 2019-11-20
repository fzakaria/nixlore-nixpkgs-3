From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Twitch-Chat-Downloader: init with dependencies
Date: Wed, 20 Nov 2019 16:57:34 +0000
Message-ID: <71166.rc348629395@nixpkgs.nixlore.dev>
In-Reply-To: <71166.patch.97e110915eed@nixpkgs.nixlore.dev>
References: <71166@nixpkgs.nixlore.dev> <71166.patch.97e110915eed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71166#discussion_r348629395
X-GitHub-Login: jonringer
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

The `|| exit 1` will only be called if the previous command failed, just return the original value
```suggestion
    "$out"/bin/tcd --help >/dev/null
```
