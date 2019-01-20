From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fff: init at 1.5
Date: Sun, 20 Jan 2019 23:29:57 +0000
Message-ID: <54388.rc249301256@nixpkgs.nixlore.dev>
In-Reply-To: <54388.patch.1691f369526e@nixpkgs.nixlore.dev>
References: <54388@nixpkgs.nixlore.dev> <54388.patch.1691f369526e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54388#discussion_r249301256
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/fff/default.nix b/pkgs/applications/misc/fff/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    install -D fff "$out/bin/fff"
> +    install -D README.md "$out/share/doc/fff/README.md"
> +    install -D fff.1 "$out/share/man/man1/fff.1"
> +    wrapProgram $out/bin/fff --prefix PATH : ${pathAdd}
> +  '';
> +
> +  meta = with stdenv.lib; {
> +      description = "Fucking Fast File-Manager";

Extra indentation again
