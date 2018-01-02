From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xkbmon: init at 0.1
Date: Tue, 02 Jan 2018 22:05:17 +0000
Message-ID: <33345.rc159326173@nixpkgs.nixlore.dev>
In-Reply-To: <33345.patch.e0d12b20b2fd@nixpkgs.nixlore.dev>
References: <33345@nixpkgs.nixlore.dev> <33345.patch.e0d12b20b2fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33345#discussion_r159326173
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/xkbmon/default.nix b/pkgs/applications/misc/xkbmon/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +
> +  installPhase = "install -D -t $out/bin xkbmon";
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://github.com/xkbmon/xkbmon;
> +    description = "Command-line keyboard layout monitor for X11";
> +    license = licenses.gpl3;
> +    platforms = platforms.unix;

This should probably be changed to linux.
