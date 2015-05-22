From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Proposed plan to package the dotNET ecosystem in Nix [Discussion]
Date: Fri, 22 May 2015 10:36:05 +0000
Message-ID: <7938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7938
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi all,

Would like to propose a plan for packaging the dotNET ecosystem in Nix.

Motivation:

Microsoft has opensourced the dotNET VM, as well as compilers and libraries. Until those things are packaged, Mono is a pretty decent runtime. F#, is an amazing language, its compiler is opensource and already packaged for Nix and it has good integration with open editors (vim/emacs/atom). In summary, it's a solid dev environment than even non-Windows users ought to consider.

Proposed Plan:

I propose that we create a pkgs/development/dotnet-modules directory which would contain dotNET libraries.
The output of these derivations should be a single file in the store in the nupkg format.
The nupkg (Nuget package) format is essentially is a zip file containing some metadata and the compiled library DLLs.
Some of the derivations would simply download packages from Nuget.org or Myget.org and the nix files would contain package name, version number, server (Nuget/Myget/etc.) and hash.
When source is available, and someone has taken the time to package it, derivations can also build the libraries from source and still produce the nupkg file.

Outputing a single nupkg (zip) file rather than a directory containing the DLLs might seem odd, but dotnet applications typically expect nupkg files as inputs to build and will copy all the DLLs they need in order to run. This may lead to some duplication of files, but that's a problem for another day..

Building from source can get tricky as the nuget tool typically hits the network to fetch dependencies, and obviously we can't have that in Nix. I think Paket (written by @forki et al.) can be a great resource to tackle that problem.

If we generate a directory containing all the nupkg dependencies of a project we are about to build, we can tell Paket to troll through all the project files (fsproj/csproj/etc.) and set them up to use our locally downloaded mirror (hopefully) without ever hitting the network.

Paket will also be invaluable in figuring what are the dependencies that are needed (and their dependencies), etc.

I think the build process should look something like:
``` nix
{ stdenv, fetchgit, paket, paketHelper,
  mono, lib1, lib2, lib3 }:

stdenv.mkDerivation {
    version = "1.2.3";
    revision = "7560726734fc7267de2fa9abed2509968deefaa8";
    name = "blah-${version}";

    src = fetchgit {
        url = "https://github.com/blah/blah.git";
        rev = revision;
        sha256 = "1hbnckc4gvqkknf8gh1k7iwqb4vdzifdjd19i60fnczly5v8m1c3";
    };

    paketRepo = paketHelper.makePaketRepo [ lib1 lib2 lib3 ]
    paketDeps = ./paket.references

    postPatch = ''
      # Just copy the paket.references file patching the source line at
      # the beginning to point to the folder created by paketHelper.makePaketRepo
      (echo source ${paketRepo}; grep -v ^source "${paketDeps}") > paket.references

      # Copy the input packages in the packages folder and troll the project
      # files and patch them appropriately
      ${paket}/bin/paket install --hard
    '';

    build = ''
      ${mono}/bin/xbuild
      # Whatever commmand produces the nupkg file
    '';

    # For libraries, install phase should be to copy the nupkg file in the store
    # For applications, something like:
    install = ''
      mkdir -p "$out/opt/blah"
      cp -rv "bin/x64/Release/"* "$out/opt/blah"
      # cp -rv "bin/x64/Debug/"* "$out/opt/blah" <= if you want debugging symbols
      # Create some wrapper:
      cat > "$out/bin/blah" << EOF
      #! ${bash}/bin/bash
      exec ${mono}/bin/mono $out/opt/blah/Blah.exe
      EOF
      chmod 755 "$out/bin/blah"
    '';
}
```
We can of course create a buildDotNetPackage function once we've ironed out the kinks.

Let me know your thoughts.

Cc @lethalman

---
GitHub: https://github.com/NixOS/nixpkgs/issues/7938
