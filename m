From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exodus: init at 19.5.24
Date: Mon, 27 May 2019 09:42:04 +0000
Message-ID: <62111.rc287721644@nixpkgs.nixlore.dev>
In-Reply-To: <62111.patch.e84996118026@nixpkgs.nixlore.dev>
References: <62111@nixpkgs.nixlore.dev> <62111.patch.e84996118026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62111#discussion_r287721644
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/altcoins/exodus/default.nix b/pkgs/applications/altcoins/exodus/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +
> +  installPhase = ''
> +	mkdir -p $out/bin $out/share/applications
> +	cd Exodus-linux-x64
> +	cp -r . $out
> +	ln -s $out/Exodus $out/bin/Exodus
> +	ln -s $out/exodus.desktop $out/share/applications
> +	substituteInPlace $out/share/applications/exodus.desktop --replace 'Exec=bash -c "cd `dirname %k` && ./Exodus"' "Exec=Exodus"

Maybe split this command onto multiple lines like the patchelf one below
