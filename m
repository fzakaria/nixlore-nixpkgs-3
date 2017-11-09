From: "earldouglas" <earldouglas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ebook2cw: init at 0.8.2
Date: Thu, 09 Nov 2017 03:10:41 +0000
Message-ID: <31416.rc149857708@nixpkgs.nixlore.dev>
In-Reply-To: <31416.patch.2dc5f7c74b9e@nixpkgs.nixlore.dev>
References: <31416@nixpkgs.nixlore.dev> <31416.patch.2dc5f7c74b9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31416#discussion_r149857708
X-GitHub-Login: earldouglas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/ebook2cw/default.nix b/pkgs/applications/misc/ebook2cw/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +  makeFlags = [ "DESTDIR=$(out)" ];
> +
> +  meta = with stdenv.lib; {
> +    description = "Convert ebooks to Morse MP3s/OGGs";
> +    homepage = http://fkurz.net/ham/ebook2cw.html;
> +    license = licenses.gpl2;
> +    platforms = platforms.linux;

This should build on other platforms as well, but I have no way to test it.
