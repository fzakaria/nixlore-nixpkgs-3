From: "faukah" <faukah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jacket: init at 0.46.1
Date: Thu, 03 Dec 2026 21:16:21 +0000
Message-ID: <596871.rc4791610046@nixpkgs.nixlore.dev>
In-Reply-To: <596871.patch.1673f8f27889@nixpkgs.nixlore.dev>
References: <596871@nixpkgs.nixlore.dev> <596871.patch.1673f8f27889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596871#discussion_r4791610046
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261203211621.mKYPMkJUk6AXTDZMoKlcb8XokQqDTtIFYmCFRrWwS6U@z>

> diff --git a/pkgs/by-name/ja/jacket/package.nix b/pkgs/by-name/ja/jacket/package.nix
> @@ -0,0 +1,140 @@
> [...]
> +    $out/bin/jailint -D warnings hello.jai
> +    $out/bin/jacket build hello.jai -exe hello
> +    ./hello | grep -qx 'hello from nix'
> +    $out/bin/jaic record.jai -exe record
> +    status=0; ./record || status=$?
> +    test "$status" = 42
> +    printf 'main :: ()  {\nx:=1;\n}\n' | $out/bin/jaifmt --stdin | grep -q 'x := 1;'
> +    popd

do we really need to write and compile a whole jai program in here?
