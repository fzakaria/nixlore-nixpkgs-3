From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] home-assistant: init at 0.62.1
Date: Tue, 23 Jan 2018 16:16:44 +0000
Message-ID: <34188.rc163295011@nixpkgs.nixlore.dev>
In-Reply-To: <34188.patch.5bf6d94473cf@nixpkgs.nixlore.dev>
References: <34188@nixpkgs.nixlore.dev> <34188.patch.5bf6d94473cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34188#discussion_r163295011
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +    requests pyyaml pytz pip jinja2 voluptuous typing aiohttp yarl async-timeout chardet astral certifi
> +    # From running hass
> +    hass-frontend sqlalchemy netdisco xmltodict user-agents
> +  ] ++ extraPackages python.pkgs;
> +
> +  makeWrapperArgs = [ "--add-flags --skip-pip" ];
> +
> +  doCheck = false;

comment with reason?
