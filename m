From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] pgsidekick: init at unstable-2014-11-23
Date: Mon, 18 Jan 2021 17:26:45 +0000
Message-ID: <73720.rc559713656@nixpkgs.nixlore.dev>
In-Reply-To: <73720.r570680181@nixpkgs.nixlore.dev>
References: <73720@nixpkgs.nixlore.dev> <73720.r570680181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73720#discussion_r559713656
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/pgsidekick/default.nix b/pkgs/tools/misc/pgsidekick/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    sha256 = "0mdalcp7kshky17jfca25c1377z4vg06191gz33ap0j2bwdb9kwv";
> +  };
> +  buildInputs = [ postgresql ];
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    cp pglisten pglater $out/bin
> +  '';
> +  meta = with stdenv.lib; {

```suggestion
  '';

  meta = with lib; {
```
