From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] WIP: atril: init at 1.19.0
Date: Sun, 14 May 2017 12:20:10 +0000
Message-ID: <25765.rc116379437@nixpkgs.nixlore.dev>
In-Reply-To: <25765.patch.9c72fd260465@nixpkgs.nixlore.dev>
References: <25765@nixpkgs.nixlore.dev> <25765.patch.9c72fd260465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25765#discussion_r116379437
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/mate/atril/default.nix b/pkgs/desktops/mate/atril/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  configureFlags = [ "--disable-caja" ];
> +  
> +  meta = {
> +    description = "Atril is a simple multi-page document viewer for the MATE desktop";
> +    homepage = "http://mate-desktop.org";
> +    license = with stdenv.lib.licenses; [ gpl2 ];
> +    platforms = stdenv.lib.platforms.unix;
> +  };

In `license` you used  `with`, but in `platforms` you did not. It would be more consistent with it is used in both or in none of them.
