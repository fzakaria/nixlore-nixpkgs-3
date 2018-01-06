From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] metabase: init at 0.27.2
Date: Sat, 06 Jan 2018 15:46:45 +0000
Message-ID: <33460.rc160028252@nixpkgs.nixlore.dev>
In-Reply-To: <33460.patch.9e5ead47d6c8@nixpkgs.nixlore.dev>
References: <33460@nixpkgs.nixlore.dev> <33460.patch.9e5ead47d6c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33460#discussion_r160028252
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/metabase/default.nix b/pkgs/servers/metabase/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  installPhase = ''
> +    mkdir -p $out/share/java
> +    ln -s $jar $out/share/java/metabase.jar
> +    makeWrapper ${jre}/bin/java $out/bin/metabase --add-flags "-jar $out/share/java/metabase.jar"
> +  '';
> +
> +  meta = with lib; {
> +    description = "Metabase is the easy, open source way for everyone in your company to ask questions and learn from data.";

Please simplify `Foo is a ...` to `A ...` and drop trailing punctuation.
