From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] j: 808 -> 807
Date: Wed, 03 Oct 2018 17:51:01 +0000
Message-ID: <47778.rc222405560@nixpkgs.nixlore.dev>
In-Reply-To: <47778.patch.91c6d352f939@nixpkgs.nixlore.dev>
References: <47778@nixpkgs.nixlore.dev> <47778.patch.91c6d352f939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47778#discussion_r222405560
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/j/default.nix b/pkgs/development/interpreters/j/default.nix
> @@ -60,16 +66,17 @@ stdenv.mkDerivation rec {
> [...]
> -    # do
> -    #   echo $f
> -    #   $JBIN/jconsole < $f
> -    # done
> +    for f in *.ijs
> +    do
> +      echo $f
> +      $JBIN/jconsole < $f > /dev/null || echo FAIL && echo PASS

does this redirect the actual error messages to `/dev/null`?
