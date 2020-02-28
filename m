From: "amahoneyLIT" <amahoneyLIT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nomachine-client hash mismatch
Date: Fri, 28 Feb 2020 02:35:21 +0000
Message-ID: <80577.c592281590@nixpkgs.nixlore.dev>
In-Reply-To: <80577@nixpkgs.nixlore.dev>
References: <80577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80577#issuecomment-592281590
X-GitHub-Login: amahoneyLIT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried overriding the hash (any tip on how to more properly do this would be appreciated), but still got build errors

in my configuration.nix under environment.systemPackages
```
    nomachine-client
      (pkgs.nomachine-client.overrideAttrs (old: {
        src = fetchurl {
          #url = "https://download.nomachine.com/download/${versionMajor}/Linux/nomachine_${version}_${versionBuild_x86_64}_x86_64.tar.gz";
          url = "https://download.nomachine.com/download/6.8/Linux/nomachine_6.8.1_1_x86_64.tar.gz";
          sha256 = "086i6pcz4prgcjlkh5s8s9587d2c76g6jg1dl5nddp8l51qmf0s2";
        };
    }))

```

result:

```
unpacking source archive /nix/store/b0jdnjhcjb3liisxrhrgkpfzvxza9v4z-nomachine_6.8.1_1_x86_64.tar.gz

gzip: stdin: not in gzip format
tar: Child returned status 1
tar: Error is not recoverable: exiting now
do not know how to unpack source archive /nix/store/b0jdnjhcjb3liisxrhrgkpfzvxza9v4z-nomachine_6.8.1_1_x86_64.tar.gz
builder for '/nix/store/6iah2i4c7c6zggnnpd98gmz06vr60nn7-nomachine-client-6.8.1.drv' failed with exit code 1
cannot build derivation '/nix/store/qsihyalmkvzc2ryaszx4lpxwyvvmij9p-system-path.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/ib8r74dnhz65dnp6qn291kg7bn2mkzsj-nixos-system-nixos-20.03pre209840.a65f338ccbd.drv': 1 dependencies couldn't be built
error: build of '/nix/store/ib8r74dnhz65dnp6qn291kg7bn2mkzsj-nixos-system-nixos-20.03pre209840.a65f338ccbd.drv' failed
```
