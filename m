From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: closure size: protobuf depends on C++ compiler
Date: Sat, 11 Apr 2020 15:41:31 +0000
Message-ID: <73919.c612449661@nixpkgs.nixlore.dev>
In-Reply-To: <73919@nixpkgs.nixlore.dev>
References: <73919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73919#issuecomment-612449661
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The last time I checked, on Linux it included `gcc`, which was pretty bad too (130 MB):

That seems to be fixed now:

```
$ nix path-info -Sh $(nix-store -q --references /nix/store/rmwda8bcsjaim9ng68siavp0scx9ipkv-protobuf-3.7.1)
/nix/store/5zzgkw8f7p4514bbmr018fyyyvpd46kp-gcc-9.2.0-lib 	  32.8M
/nix/store/a3q9zl42d0hmgwmgzwkxi5qd88055fh8-zlib-1.2.11   	  27.0M
/nix/store/aag9d1y4wcddzzrpfmfp9lcmc7skd7jk-glibc-2.27    	  26.8M
# together
/nix/store/rmwda8bcsjaim9ng68siavp0scx9ipkv-protobuf-3.7.1	  56.7M
```

Only depends on `gcc-lib`, not `gcc`.
