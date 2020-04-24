From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] remarkable-mouse: init at 5.2.1
Date: Fri, 24 Apr 2020 12:04:48 +0000
Message-ID: <85899.rc414523078@nixpkgs.nixlore.dev>
In-Reply-To: <85899.patch.a3c6bf8c9514@nixpkgs.nixlore.dev>
References: <85899@nixpkgs.nixlore.dev> <85899.patch.a3c6bf8c9514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85899#discussion_r414523078
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/remarkable/remarkable-mouse/default.nix b/pkgs/applications/misc/remarkable/remarkable-mouse/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +  propagatedBuildInputs = with pythonPackages; [ screeninfo paramiko pynput libevdev ];
> +
> +  meta = with stdenv.lib; {
> +    description = "A program to use a reMarkable as a graphics tablet";
> +    homepage = "https://github.com/evidlo/remarkable_mouse";
> +    license = licenses.gpl3;
> +    maintainers = [ maintainers.nickhu ];
> +    platforms = platforms.all;

You're sure about that? did you test it on Darwin?
