From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] instead-launcher: init at 0.6.3
Date: Sat, 01 Apr 2017 02:32:30 +0000
Message-ID: <24521.rc109275200@nixpkgs.nixlore.dev>
In-Reply-To: <24521.rc109274426@nixpkgs.nixlore.dev>
References: <24521@nixpkgs.nixlore.dev> <24521.rc109274426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24521#discussion_r109275200
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/instead-launcher/default.nix b/pkgs/games/instead-launcher/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  buildInputs = [ zlib ];
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://instead.syscall.ru/wiki/en/instead-launcher;
> +    description = "Install and play games from INSTEAD repository";
> +    license = licenses.gpl2;
> +    platforms = platforms.linux;
> +    maintainers = with maintainers; [ orivej ];

No, this would make it more difficult to add new maintainers, and [nixpkgs manual](https://nixos.org/nixpkgs/manual/) supports this style with most of its examples. I will reconsider if the manual adopts the style you suggest.
