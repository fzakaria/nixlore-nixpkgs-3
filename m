From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nicotine-plus: init at 1.4.1
Date: Sat, 02 Feb 2019 00:32:03 +0000
Message-ID: <53717.rc253240668@nixpkgs.nixlore.dev>
In-Reply-To: <53717.patch.f6a708e4242d@nixpkgs.nixlore.dev>
References: <53717@nixpkgs.nixlore.dev> <53717.patch.f6a708e4242d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53717#discussion_r253240668
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/soulseek/nicotine-plus/default.nix b/pkgs/applications/networking/soulseek/nicotine-plus/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +           geoipDatabase = geolite-legacy;
> +         }));
> +     }));
> +
> +  # Insert real docs directory.
> +  # os.getcwd() is not needed
> +  patchPhase = ''
> +    sed -e 's|paths.append(os.getcwd())|paths.append("'"$out"/doc'")|' -i ./pynicotine/gtkgui/frame.py

Please use `substituteInPlace`, it reports if substitution can't be performed.
