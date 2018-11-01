From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gImageReader: init at 3.2.99 [rdy]
Date: Thu, 01 Nov 2018 15:21:18 +0000
Message-ID: <46844.rc230080804@nixpkgs.nixlore.dev>
In-Reply-To: <46844.rc229487816@nixpkgs.nixlore.dev>
References: <46844@nixpkgs.nixlore.dev> <46844.rc229487816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46844#discussion_r230080804
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/gImageReader/default.nix b/pkgs/applications/misc/gImageReader/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +
> +  # interface type can be where <type> is either gtk, qt5, qt4
> +  cmakeFlags = [ "-DINTERFACE_TYPE=${variant}" ];
> +
> +  meta = with stdenv.lib; {
> +    description = "A simple Gtk/Qt front-end to tesseract-ocr";
> +    homepage = https://github.com/manisandro/gImageReader;
> +    license = licenses.gpl3;

oh nice, didn't know about the difference
