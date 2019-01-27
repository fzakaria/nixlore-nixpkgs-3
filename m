From: "mmai" <mmai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] funkwhale: init at 0.20.0
Date: Sun, 27 Jan 2019 12:59:34 +0000
Message-ID: <53416.rc251235338@nixpkgs.nixlore.dev>
In-Reply-To: <53416.rc245867550@nixpkgs.nixlore.dev>
References: <53416@nixpkgs.nixlore.dev> <53416.rc245867550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53416#discussion_r251235338
X-GitHub-Login: mmai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/funkwhale/0001-changes.patch b/pkgs/servers/web-apps/funkwhale/0001-changes.patch
> @@ -0,0 +1,31 @@
> [...]
> +-try:
> +-    env.read_env(ROOT_DIR.file(".env"))
> +-except FileNotFoundError:
> +-    pass
> ++env.read_env(env_file=env.str('FUNKWHALE_ENV_FILE', '.env'))
> + 
> + FUNKWHALE_HOSTNAME = None
> + FUNKWHALE_HOSTNAME_SUFFIX = env("FUNKWHALE_HOSTNAME_SUFFIX", default=None)

No need for a patch anymore with the funkwhale 0.18 version
