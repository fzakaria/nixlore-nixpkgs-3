From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jamulus: init at 3.5.3
Date: Sun, 17 May 2020 20:25:44 +0000
Message-ID: <87914.rc426301267@nixpkgs.nixlore.dev>
In-Reply-To: <87914.rc426266039@nixpkgs.nixlore.dev>
References: <87914@nixpkgs.nixlore.dev> <87914.rc426266039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87914#discussion_r426301267
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/jamulus/default.nix b/pkgs/applications/audio/jamulus/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  buildPhase = ''
> +    make clean
> +    make
> +  '';
> +
> +  installPhase = ''
> +    mkdir -p $out/bin

I have no experience with qmake but looking at their documentation, they apparently consider installing files an advanced feature:

https://doc.qt.io/qt-5/qmake-advanced-usage.html#installing-files

It would likely consist of adding something like:

https://github.com/NixOS/nixpkgs/blob/4b4e2b390ae53e1213081504b201a8e0e2e566f7/pkgs/applications/misc/qt-box-editor/default.nix#L26-L30

somewhere inside the unix section of the project file:

https://github.com/corrados/jamulus/blob/d1966d94232a37a7a9233c68d8d8ec3184040e98/Jamulus.pro#L264-L304
