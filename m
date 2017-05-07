From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] winusb: init at 2017-01-30
Date: Sun, 07 May 2017 07:57:34 +0000
Message-ID: <25536.rc115136558@nixpkgs.nixlore.dev>
In-Reply-To: <25536.rc115135893@nixpkgs.nixlore.dev>
References: <25536@nixpkgs.nixlore.dev> <25536.rc115135893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25536#discussion_r115136558
X-GitHub-Login: bjornfor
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

I asked upstream about making a release: https://github.com/slacka/WinUSB/issues/88
