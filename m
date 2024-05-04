From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LLD linker does not have required nixpkgs wrapper script and flags
Date: Sat, 04 May 2024 10:52:57 +0000
Message-ID: <24744.c2094118403@nixpkgs.nixlore.dev>
In-Reply-To: <24744@nixpkgs.nixlore.dev>
References: <24744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24744#issuecomment-2094118403
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's a wrapped `bintools` that's cross-platform and includes `lld` (tested on `linux` and `darwin`):

```nix
{ clangStdenv, lld, path }:

clangStdenv.cc.bintools.override {
  extraBuildCommands = ''
    for ld in $(find ${lld}/bin -name "ld*" -printf "%f\n"); do
      wrap ${clangStdenv.cc.bintools.targetPrefix}$ld \
           ${path + /pkgs/build-support/bintools-wrapper/ld-wrapper.sh} \
           ${lld}/bin/$ld
    done
  '';
}
```
