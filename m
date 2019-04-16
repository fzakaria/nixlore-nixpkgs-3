From: "matthew-piziak" <matthew-piziak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot use Stack and libsodium
Date: Tue, 16 Apr 2019 17:34:54 +0000
Message-ID: <59374.c483771370@nixpkgs.nixlore.dev>
In-Reply-To: <59374@nixpkgs.nixlore.dev>
References: <59374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59374#issuecomment-483771370
X-GitHub-Login: matthew-piziak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You're right...I used `--extra-lib-dirs=/nix/store/kgq1fxb7c84r212kmq4p8zcxyi7fv51r-libsodium-1.0.16/lib --extra-include-dirs=/nix/store/n6cnnyj7fq8rislwq1557f00ylpvbk9a-libsodium-1.0.16-dev/include` and that worked for me. I had to install both `out` and `dev` like this: 
```
buildInputs = [ pkgs.libsodium.dev pkgs.libsodium.out ];
```

Thank you for the assistance! That said...does this make sense to you? It seems pretty confusing to me that I'd have to install two packages.
