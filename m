From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Undocumented / impossible: override go modules
Date: Mon, 14 Jun 2021 01:17:26 +0000
Message-ID: <86349.c860307285@nixpkgs.nixlore.dev>
In-Reply-To: <86349@nixpkgs.nixlore.dev>
References: <86349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86349#issuecomment-860307285
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This one is a bit shorter:

@Mic92 this doesn't work for me, trying with:
```nix
{
  kopia_unstable = nixos-2105.kopia.overrideAttrs (old:
    let
      version = "ede09c15854ce74fde40603a6857ed3991ba666c";
      src = nixos-2105.fetchFromGitHub {
        owner = "kopia";
        repo = "kopia";
        rev = version;
        sha256 = "0wdkwpsgmycbiq8dvng3d0ps5qp87b7k1xvw8rv2wk1qzrrp6d93";
      };
    in
      rec {
        name = "kopia-${version}";
        inherit src;
        go-modules = (nixos-2105.buildGoModule {
          inherit name src;
          vendorSha256 = "1idg6l9cnii6694kdmv9sc42c0bzk7pk67sdlglkaz52kg5hc6bd";
      }).go-modules;
  });
}
```
Error output:
```
these derivations will be built:
  /nix/store/d5ada6p0wl6pnz6xm4r5ws50yvha1c36-kopia-ede09c15854ce74fde40603a6857ed3991ba666c-go-modules.drv
  /nix/store/nvixyjbfji4ljlyqkhx32323ip5zq6a7-kopia-ede09c15854ce74fde40603a6857ed3991ba666c.drv
building '/nix/store/d5ada6p0wl6pnz6xm4r5ws50yvha1c36-kopia-ede09c15854ce74fde40603a6857ed3991ba666c-go-modules.drv'...
copying 1 paths...
copying path '/nix/store/mbhc8w8qxckv4j1rwz7mlaljahv6m46w-kopia-ede09c15854ce74fde40603a6857ed3991ba666c-go-modules' from 'ssh://...
building '/nix/store/nvixyjbfji4ljlyqkhx32323ip5zq6a7-kopia-ede09c15854ce74fde40603a6857ed3991ba666c.drv'...
copying 1 paths...
copying path '/nix/store/0y74vrvy799phqqwl781q9xadzqaj5ly-kopia-0.8.4-go-modules' to 'ssh://...
unpacking sources
unpacking source archive /nix/store/w9zd6h50l258cdzkmja19pfvzih51ywj-source
source root is source
patching sources
configuring
building
Building subPackage ./.
go: inconsistent vendoring in /build/source:
        cloud.google.com/go/storage@v1.15.0: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
        github.com/Azure/azure-pipeline-go@v0.2.3: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
        github.com/aws/aws-sdk-go@v1.38.41: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
        github.com/dustinkirkland/golang-petname@v0.0.0-20191129215211-8e5a1ed0cff0: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
        github.com/fatih/color@v1.12.0: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
        github.com/golang/protobuf@v1.5.2: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
        github.com/klauspost/compress@v1.12.2: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
        github.com/pierrec/lz4@v2.6.0+incompatible: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
        github.com/pkg/profile@v1.6.0: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
        github.com/sanity-io/litter@v1.3.0: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
        gocloud.dev@v0.23.0: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
        golang.org/x/crypto@v0.0.0-20210506145944-38f3c27a63bf: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
        golang.org/x/net@v0.0.0-20210505214959-0714010a04ed: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
        golang.org/x/oauth2@v0.0.0-20210427180440-81ed05c6b58c: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
        golang.org/x/sys@v0.0.0-20210503173754-0981d6026fa6: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
        google.golang.org/api@v0.46.0: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
        google.golang.org/grpc@v1.37.1: is explicitly required in go.mod, but not marked as explicit in vendor/modules.txt
        cloud.google.com/go/storage@v1.14.0: is marked as explicit in vendor/modules.txt, but not explicitly required in go.mod
        github.com/Azure/go-autorest/autorest@v0.11.18: is marked as explicit in vendor/modules.txt, but not explicitly required in go.mod
        github.com/aws/aws-sdk-go@v1.38.13: is marked as explicit in vendor/modules.txt, but not explicitly required in go.mod
        github.com/fatih/color@v1.10.0: is marked as explicit in vendor/modules.txt, but not explicitly required in go.mod
        github.com/golang/protobuf@v1.5.1: is marked as explicit in vendor/modules.txt, but not explicitly required in go.mod
        github.com/google/wire@v0.5.0: is marked as explicit in vendor/modules.txt, but not explicitly required in go.mod
        github.com/klauspost/compress@v1.11.13: is marked as explicit in vendor/modules.txt, but not explicitly required in go.mod
        github.com/pkg/profile@v1.5.0: is marked as explicit in vendor/modules.txt, but not explicitly required in go.mod
        gocloud.dev@v0.22.0: is marked as explicit in vendor/modules.txt, but not explicitly required in go.mod
        golang.org/x/crypto@v0.0.0-20210317152858-513c2a44f670: is marked as explicit in vendor/modules.txt, but not explicitly required in go.mod
        golang.org/x/net@v0.0.0-20210316092652-d523dce5a7f4: is marked as explicit in vendor/modules.txt, but not explicitly required in go.mod
        golang.org/x/oauth2@v0.0.0-20210313182246-cd4f82c27b84: is marked as explicit in vendor/modules.txt, but not explicitly required in go.mod
        golang.org/x/sys@v0.0.0-20210320140829-1e4c9ba3b0c4: is marked as explicit in vendor/modules.txt, but not explicitly required in go.mod
        google.golang.org/api@v0.43.0: is marked as explicit in vendor/modules.txt, but not explicitly required in go.mod
        google.golang.org/grpc@v1.36.1: is marked as explicit in vendor/modules.txt, but not explicitly required in go.mod

        To ignore the vendor directory, use -mod=readonly or -mod=mod.
        To sync the vendor directory, run:
                go mod vendor
```
