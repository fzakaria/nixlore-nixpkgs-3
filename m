From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] winusb: init at 2017-01-30
Date: Sun, 07 May 2017 07:32:00 +0000
Message-ID: <25536.rc115136078@nixpkgs.nixlore.dev>
In-Reply-To: <25536.rc115135893@nixpkgs.nixlore.dev>
References: <25536@nixpkgs.nixlore.dev> <25536.rc115135893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25536#discussion_r115136078
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/winusb/default.nix b/pkgs/tools/misc/winusb/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +      --prefix PATH : ${stdenv.lib.makeBinPath [ gksu ]}
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Create bootable USB disks from Windows ISO images";
> +    homepage = https://github.com/slacka/WinUSB;
> +    license = licenses.gpl3;
> +    maintainers = with maintainers; [ bjornfor gnidorah ];

@FRidh He's the package creator https://github.com/bjornfor/nixos-config/blob/master/packages/winusb/default.nix He's doesn't like that there is no release of WinUSB yet, and so the random commit was picked by him, but I found this package already well useful and usable at that state.
