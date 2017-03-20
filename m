From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coursier: init at 1.0.0-M15
Date: Mon, 20 Mar 2017 12:01:58 +0000
Message-ID: <24108.rc106884243@nixpkgs.nixlore.dev>
In-Reply-To: <24108.patch.8d182a7e6b61@nixpkgs.nixlore.dev>
References: <24108@nixpkgs.nixlore.dev> <24108.patch.8d182a7e6b61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24108#discussion_r106884243
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/coursier/default.nix b/pkgs/development/tools/coursier/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp ${src} $out/bin/coursier
> +    chmod +x $out/bin/coursier
> +    wrapProgram $out/bin/coursier --prefix PATH ":" ${jre}/bin ;
> +  '';
> +
> +  meta = with stdenv.lib; {

Would you like to add yourself as a maintainer?

Either way, can you add me, as I will be using this?
