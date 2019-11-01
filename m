From: "novoxd" <novoxd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] act: init at 0.1.3
Date: Fri, 01 Nov 2019 13:20:24 +0000
Message-ID: <70615.c548785151@nixpkgs.nixlore.dev>
In-Reply-To: <70615@nixpkgs.nixlore.dev>
References: <70615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70615#issuecomment-548785151
X-GitHub-Login: novoxd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Lassulus fixed sha mismatch please recheck.

 @kalbasit as I know you are working with go in nixpkgs (had read your post about buildGoModule). I found some issue while rebuilding this tool, I don't know is it an error or it something wrong in my system. Previously on 18.09 the build was fine and now after upgrade to 19.09 I have an error `go: error loading module requirements`. I googled this issue https://github.com/golang/go/issues/31162 seems like related. Form [stakoverflow link  ](https://stackoverflow.com/questions/55430150/go111module-on-error-loading-module-requirements) looks like some problems in new go version with old packages. I am not so familiar with go and its ecosystem so I cant determine what is the error and where it happened, so need some help.
```
nix-build -E 'with import <nixpkgs> {}; callPackage ./default.nix {}'
these derivations will be built:
  /nix/store/4ahav8mgks3nmjkpgypvrrbd3isigxg8-act-0.1.3-go-modules.drv
  /nix/store/hnq4f3p1b5fbq20nwkglvgw8v593xja5-act-0.1.3.drv
building '/nix/store/4ahav8mgks3nmjkpgypvrrbd3isigxg8-act-0.1.3-go-modules.drv'...
unpacking sources
unpacking source archive /nix/store/i7sn1mplclhcslx3jr4qbjp4335l80x4-source
source root is source
patching sources
configuring
building
go: finding github.com/opencontainers/image-spec v1.0.1
go: finding github.com/actions/workflow-parser v1.0.0
...
go: finding google.golang.org/genproto v0.0.0-20190128161407-8ac453e89fca
go: error loading module requirements
builder for '/nix/store/4ahav8mgks3nmjkpgypvrrbd3isigxg8-act-0.1.3-go-modules.drv' failed with exit code 1
cannot build derivation '/nix/store/hnq4f3p1b5fbq20nwkglvgw8v593xja5-act-0.1.3.drv': 1 dependencies couldn't be built
error: build of '/nix/store/hnq4f3p1b5fbq20nwkglvgw8v593xja5-act-0.1.3.drv' failed

```
