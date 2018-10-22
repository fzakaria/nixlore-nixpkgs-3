From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sourcetrail: init at 2018.3.55
Date: Mon, 22 Oct 2018 14:48:41 +0000
Message-ID: <47594.rc227010279@nixpkgs.nixlore.dev>
In-Reply-To: <47594.patch.444ce2dbdf99@nixpkgs.nixlore.dev>
References: <47594@nixpkgs.nixlore.dev> <47594.patch.444ce2dbdf99@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47594#discussion_r227010279
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/sourcetrail/default.nix b/pkgs/development/tools/sourcetrail/default.nix
> @@ -0,0 +1,64 @@
> [...]
> +    mv -v data/gui/icon/project_256_256.png $out/share/icons/project-sourcetrail.png
> +
> +    mkdir -p $out/share/sourcetrail/doc
> +    mv -v README EULA.txt $out/share/sourcetrail/doc
> +    mv -v plugin $out/share/sourcetrail
> +
> +    cp -rv . $out/opt
> +    rm $out/opt/lib/libssl.so

Does a symlink works here? Then LD_LIBRARY_PATH becomes unnecessary.
