From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phoronix-test-suite: init at 8.8.1
Date: Thu, 06 Jun 2019 11:08:15 +0000
Message-ID: <62509.rc291131920@nixpkgs.nixlore.dev>
In-Reply-To: <62509.patch.01c37106097a@nixpkgs.nixlore.dev>
References: <62509@nixpkgs.nixlore.dev> <62509.patch.01c37106097a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62509#discussion_r291131920
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/phoronix-test-suite/default.nix b/pkgs/tools/misc/phoronix-test-suite/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  installPhase = ''
> +    ./install-sh $out
> +    wrapProgram $out/bin/phoronix-test-suite \
> +    --set PHP_BIN ${php}/bin/php \
> +    --prefix PATH : ${stdenv.lib.makeBinPath [ gnumake gcc ]}
> +  '';
> +
> +  meta = {

```suggestion
  meta = with stdenv.lib; {
```
makes the lines below more readable.
