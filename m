From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xidlehook: init at 0.4.6
Date: Fri, 04 May 2018 16:02:14 +0000
Message-ID: <39968.rc186128452@nixpkgs.nixlore.dev>
In-Reply-To: <39968.patch.cf09900bbcca@nixpkgs.nixlore.dev>
References: <39968@nixpkgs.nixlore.dev> <39968.patch.cf09900bbcca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39968#discussion_r186128452
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/xidlehook/default.nix b/pkgs/tools/X11/xidlehook/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    wrapProgram $out/bin/xidlehook --prefix LD_LIBRARY_PATH : ${libpulseaudio}/lib
> +  '';
> +
> +  meta = with lib; {
> +    description = "xautolock rewrite in Rust, with a few extra features";
> +    homepage = https://github.com/jD91mZM2/xidlehook;
> +    license = licenses.mit;
> +    maintainer = maintainers.jD91mZM2;

you could fix the borg eval check as follows:
```
maintainers = [ maintainers.jD91mZM2 ];
platforms = platforms.unix;
```
