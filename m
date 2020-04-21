From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Add Crossfire and Deliantra multiplayer RPG servers
Date: Tue, 21 Apr 2020 16:56:41 +0000
Message-ID: <66415.rc412327448@nixpkgs.nixlore.dev>
In-Reply-To: <66415.patch.c5d61a5e93dc@nixpkgs.nixlore.dev>
References: <66415@nixpkgs.nixlore.dev> <66415.patch.c5d61a5e93dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66415#discussion_r412327448
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/deliantra/deliantra-server.nix b/pkgs/games/deliantra/deliantra-server.nix
> @@ -0,0 +1,39 @@
> [...]
> +  postFixup = ''
> +    wrapProgram $out/bin/cfutil --prefix PERL5LIB : $PERL5LIB
> +    wrapProgram $out/bin/deliantra-server --prefix PERL5LIB : $PERL5LIB
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Server for the Deliantra free MMORPG";
> +    homepage = http://www.deliantra.net/;

```suggestion
    homepage = "http://www.deliantra.net/";
```
