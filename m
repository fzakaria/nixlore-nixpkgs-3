From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: go package contains 420 MB intermediate build files
Date: Sat, 23 Jun 2018 23:14:20 +0000
Message-ID: <42465.c399716839@nixpkgs.nixlore.dev>
In-Reply-To: <42465@nixpkgs.nixlore.dev>
References: <42465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42465#issuecomment-399716839
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe the https://github.com/NixOS/nixpkgs/blob/2e5e26d64d07976cdaf089ae90fbefe29335cffe/pkgs/development/compilers/go/1.10.nix#L171-L174

need an added

```
rm -r $out/share/go/pkg/obj 
```
