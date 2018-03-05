From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] meson: set multiple output dirs in setup hook
Date: Mon, 05 Mar 2018 09:49:58 +0000
Message-ID: <36326.rc172133642@nixpkgs.nixlore.dev>
In-Reply-To: <36326.patch.fe73013e7d4a@nixpkgs.nixlore.dev>
References: <36326@nixpkgs.nixlore.dev> <36326.patch.fe73013e7d4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36326#discussion_r172133642
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/meson/allow-dirs-outside-of-prefix.patch b/pkgs/development/tools/build-managers/meson/allow-dirs-outside-of-prefix.patch
> @@ -0,0 +1,25 @@
> [...]
> +-                raise MesonException(m.format(option, value, prefix))
> +-            # Convert path to be relative to prefix
> +-            skip = len(prefix) + 1
> +-            value = value[skip:]
> ++            if commonpath([value, prefix]) == str(PurePath(prefix)):
> ++                # Convert path to be relative to prefix
> ++                skip = len(prefix) + 1
> ++                value = value[skip:]

Should this be allowed outside of nix builds?
