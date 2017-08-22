From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] et: init at 2017-03-04
Date: Tue, 22 Aug 2017 01:25:14 +0000
Message-ID: <28427.rc134366491@nixpkgs.nixlore.dev>
In-Reply-To: <28427.patch.0c54ccdd4f89@nixpkgs.nixlore.dev>
References: <28427@nixpkgs.nixlore.dev> <28427.patch.0c54ccdd4f89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28427#discussion_r134366491
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/et/default.nix b/pkgs/applications/misc/et/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    cp et-status.sh $out/bin/et-status
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Minimal libnotify-based (egg) timer for GNU/Linux";
> +    homepage = https://github.com/geistesk/et;
> +    license = licenses.gpl3;
> +    platforms = platforms.linux;

I think we could go with `platforms.unix` here, right? The code looks portable enough. :)
