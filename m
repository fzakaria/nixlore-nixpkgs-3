From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fdr: init at 4.2.0
Date: Fri, 17 Feb 2017 00:40:09 +0000
Message-ID: <22770.c280513136@nixpkgs.nixlore.dev>
In-Reply-To: <22770@nixpkgs.nixlore.dev>
References: <22770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22770#issuecomment-280513136
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would also shift the makeLibraryPath call into ```let``` but as it doesn't know about ```$out```, the call to patchelf would be:

``` shell
patchelf --set-interpreter $(cat $NIX_CC/nix-support/dynamic-linker) \
         --set-rpath "${libPath}:$out" \
         "$out/bin/$b"
```
