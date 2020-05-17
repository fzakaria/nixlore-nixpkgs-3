From: "NickHu" <NickHu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] remarkable-mouse: init at 5.2.1
Date: Sun, 17 May 2020 23:15:45 +0000
Message-ID: <85899.rc426315814@nixpkgs.nixlore.dev>
In-Reply-To: <85899.rc414523078@nixpkgs.nixlore.dev>
References: <85899@nixpkgs.nixlore.dev> <85899.rc414523078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85899#discussion_r426315814
X-GitHub-Login: NickHu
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

Given how this software is just a python script, I think it's probably going to work fine on Mac, so I'll err to leaving it enabled
