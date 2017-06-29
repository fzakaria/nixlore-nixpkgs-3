From: "johnramsden" <johnramsden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nylas-mail: 2.0.32
Date: Thu, 29 Jun 2017 00:47:38 +0000
Message-ID: <25600.rc124690777@nixpkgs.nixlore.dev>
In-Reply-To: <25600.rc124669537@nixpkgs.nixlore.dev>
References: <25600@nixpkgs.nixlore.dev> <25600.rc124669537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25600#discussion_r124690777
X-GitHub-Login: johnramsden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/nylas-mail/default.nix b/pkgs/applications/networking/mailreaders/nylas-mail/default.nix
> @@ -0,0 +1,136 @@
> [...]
> +
> +    ffrp=$(patchelf --print-rpath $out/share/nylas-mail/libffmpeg.so)
> +    patchelf --set-rpath $ffrp:$out/lib:${stdenv.cc.cc.lib}/lib:${lib.makeLibraryPath propagatedBuildInputs } \
> +      $out/share/nylas-mail/libffmpeg.so
> +
> +    # Patch binaries
> +    binrp=$(patchelf --print-rpath $out/share/nylas-mail/nylas)
> +    patchelf --interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \

Yes, I am aware, I was just wondering if all the other packages were doing it wrong as well. 

It seems to work fine for me, maybe I'm misinterpreting what you're saying but this is what I get: 

```
$ NIX_CC=/nix/store/b43ww9wkpwjxha7ql7mizxpa2vb6yk5r-gcc-wrapper-5.4.0
```

```
$ echo "$(cat $NIX_CC/nix-support/dynamic-linker)" 
/nix/store/7crrmih8c52r8fbnqb933dxrsp44md93-glibc-2.25/lib/ld-linux-x86-64.so.2
```

```
$ echo $(cat "$NIX_CC"/nix-support/dynamic-linker) 
/nix/store/7crrmih8c52r8fbnqb933dxrsp44md93-glibc-2.25/lib/ld-linux-x86-64.so.2
```
