From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] macse: init at 2.03
Date: Tue, 24 Sep 2019 09:48:36 +0000
Message-ID: <63117.rc327524057@nixpkgs.nixlore.dev>
In-Reply-To: <63117.rc327341680@nixpkgs.nixlore.dev>
References: <63117@nixpkgs.nixlore.dev> <63117.rc327341680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63117#discussion_r327524057
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/macse/default.nix b/pkgs/applications/science/biology/macse/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +    mkdir -p $out/share/java
> +    cp -s $src $out/share/java/macse.jar
> +    makeWrapper ${jre}/bin/java $out/bin/macse --add-flags "-jar $out/share/java/macse.jar"
> +    runHook postInstall
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Multiple Alignment of Coding SEquences";

My apologies... I figured typo but I was wrong.
