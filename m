From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] gawkextlib: init at unstable
Date: Mon, 02 Dec 2019 01:11:59 +0000
Message-ID: <51721.rc352389946@nixpkgs.nixlore.dev>
In-Reply-To: <51721.patch.5977631bae5d@nixpkgs.nixlore.dev>
References: <51721@nixpkgs.nixlore.dev> <51721.patch.5977631bae5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51721#discussion_r352389946
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/gawk/gawkextlib.nix b/pkgs/tools/text/gawk/gawkextlib.nix
> @@ -0,0 +1,101 @@
> [...]
> +  gawkextlib = (buildGawkextlibExtension "lib" []).overrideAttrs (old: {
> +    configureFlags = null;
> +    buildInputs = [ gawk ];
> +    postInstall = ''
> +      cp ../lib/gawkextlib.h $out/lib/.
> +    '';
> +  });
> +in {

```suggestion
in recurseIntoAttrs {
```
