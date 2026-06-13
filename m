From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] linuxcnc: module init
Date: Sat, 13 Jun 2026 21:59:34 +0000
Message-ID: <513364.rc3408667188@nixpkgs.nixlore.dev>
In-Reply-To: <513364.patch.fac049f32561@nixpkgs.nixlore.dev>
References: <513364@nixpkgs.nixlore.dev> <513364.patch.fac049f32561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513364#discussion_r3408667188
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260613215934.-TIK10V340nbXvuj1tO8TL5bB3vlpnNwIX1oGY8PL7w@z>

> diff --git a/pkgs/by-name/li/linuxcnc/package.nix b/pkgs/by-name/li/linuxcnc/package.nix
> @@ -0,0 +1,414 @@
> [...]
> +    # We need -lncurses for -lreadline, but the configure script discards the env set by NixOS before checking for -lreadline
> +    substituteInPlace configure --replace-fail '-lreadline' '-lreadline -lncurses'
> +
> +    substituteInPlace emc/usr_intf/pncconf/private_data.py \
> +      --replace-fail '/usr/share/themes' '${gtk3}/share/themes'
> +
> +    substituteInPlace emc/usr_intf/pncconf/private_data.py \
> +      --replace-fail 'self.FIRMDIR = "/lib/firmware/hm2/"' \

```suggestion
      --replace-fail '/usr/share/themes' '${gtk3}/share/themes' \
      --replace-fail 'self.FIRMDIR = "/lib/firmware/hm2/"' \
```
