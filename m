From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kotatogram-desktop: init at 1.1.5
Date: Sun, 08 Dec 2019 15:20:24 +0000
Message-ID: <75210.rc355193671@nixpkgs.nixlore.dev>
In-Reply-To: <75210.rc355190612@nixpkgs.nixlore.dev>
References: <75210@nixpkgs.nixlore.dev> <75210.rc355190612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75210#discussion_r355193671
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/telegram/kotatogram-desktop/default.nix b/pkgs/applications/networking/instant-messengers/telegram/kotatogram-desktop/default.nix
> @@ -0,0 +1,135 @@
> [...]
> +    repo = "kotatogram-desktop";
> +    rev = "k${version}";
> +    sha256 = "156r229dpxnyaxxgp1dr4vz8jla5p7r0dydhgdgk2yx1p11z6m3w";
> +    fetchSubmodules = true;
> +  };
> +
> +  # Arch patches (svn export telegram-desktop/trunk)
> +  archPatches = fetchsvn {

I can drop this with my patch for QtDBus-based notifications, so Kotatogram will not needed GTK. I just didn't except that you offer me to being a maintainer.
