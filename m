From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: package request: coinomi
Date: Fri, 02 Aug 2019 18:28:21 +0000
Message-ID: <65799.c517801289@nixpkgs.nixlore.dev>
In-Reply-To: <65799@nixpkgs.nixlore.dev>
References: <65799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65799#issuecomment-517801289
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

example of using patchelf on a prebuilt binary: https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/compilers/dotnet/sdk/default.nix

however, I would probably move the buildPhase to an installPhase for moving the files, then do the patchelf in a postFixup phase.

Then you will probably want to wrap the program with jre on the path, you'll probably want to do something like:

```
wrapProgram $out/bin/Coinomi \
      --prefix PATH ":" "${stdenv.lib.makeBinPath [ jre ]}"
```
