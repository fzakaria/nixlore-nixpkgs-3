From: "kirinnee" <kirinnee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Limited documentation on the dotnet/mono framework
Date: Wed, 23 Feb 2022 01:50:57 +0000
Message-ID: <28294.c1048381101@nixpkgs.nixlore.dev>
In-Reply-To: <28294@nixpkgs.nixlore.dev>
References: <28294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28294#issuecomment-1048381101
X-GitHub-Login: kirinnee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you so much for your reply!

I'd like to use `dotnet-ef` and I've already made a packaging request about it [here](https://github.com/NixOS/nixpkgs/issues/161332). Personally, I have been testing on how to package the simplest CLI tool, [dotnetsay](https://www.nuget.org/packages/dotnetsay/).

I am fairly limited in my knowledge of the inner workings and best-practice of .NET landscape, but would it be possible to use `makeWrapper` and use `${pkgs.dotnet}/bin ${self}/lib/..../tool.dll` where self is the `fetchNuget` already builds all `dll`. I assume this would make it platform and OS independent. What would be the caveats around this method?

Here is my current implementation:
```nix
{ nixpkgs ? import <nixpkgs> { } }:
with nixpkgs;

{
  dotnetsay = (
    let src = fetchNuGet {
      pname = "dotnetsay";
      baseName = "dotnetsay";
      version = "2.1.7";
      sha256 = "sha256-wZ/w1d4STZrOeeQQJH1EXF7LUhNLCodXmghEFUYhN4g=";
      outputFiles = [ "*" ];
      postUnpack = ''
        chmod -R +r .
      '';
    }; in
    pkgs.writeShellScriptBin "dotnetsay" ''
      ${nixpkgs.dotnet-runtime}/bin/dotnet "${src}/lib/dotnet/dotnetsay/tools/netcoreapp2.1/any/dotnetsay.dll" $@
    ''
  );
}
```
