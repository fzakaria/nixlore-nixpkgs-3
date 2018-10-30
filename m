From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gImageReader: init at 3.2.99 [rdy]
Date: Tue, 30 Oct 2018 21:11:46 +0000
Message-ID: <46844.rc229487816@nixpkgs.nixlore.dev>
In-Reply-To: <46844.patch.efbf9afb17cc@nixpkgs.nixlore.dev>
References: <46844@nixpkgs.nixlore.dev> <46844.patch.efbf9afb17cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46844#discussion_r229487816
X-GitHub-Login: jtojnar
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

Looks like it is `gpl3Plus`: https://github.com/manisandro/gImageReader/blob/a8fc69696a9639ee4122ca3fa2ed50514e225afb/gtk/src/main.cc#L8
