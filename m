From: "tw" <tw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add support for darwin to jetbrains jdk
Date: Tue, 16 Feb 2021 22:14:10 +0000
Message-ID: <84263.c780152099@nixpkgs.nixlore.dev>
In-Reply-To: <84263@nixpkgs.nixlore.dev>
References: <84263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84263#issuecomment-780152099
X-GitHub-Login: tw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edwtjo @petabyteboy apologies for the notification, do either of you have any interest in fixing this?

I'm happy to try and help if I can, I've actually played around with this locally (very new to Nix) and managed to clobber something together, although it could definitely be better (I didn't worry about getting the same version for example).

Primarily I'd love some advice on how to do the Darwin specific stuff, I saw other packages using a `darwin.nix` file

```
  src =
    if stdenv.isDarwin then
      fetchurl {
        url = "https://bintray.com/jetbrains/intellij-jbr/download_file?file_path=jbrsdk-11_0_10-osx-x64-b1341.2.tar.gz";
        sha256 = "0x9nhjb6dnj8v63l9lkd1nb4w7gfkyz446bsjcazpfqmwayd0hpz";
      }
    else
      fetchFromGitHub {
        owner = "JetBrains";
        repo = "JetBrainsRuntime";
        rev = "jb${lib.replaceStrings ["."] ["_"] version}";
        sha256 = "1gxqi6dkyriv9j29ppan638w1ns2g9m4q1sq7arf9kwqr05zim90";
      };
  installPhase =
    if stdenv.isDarwin then ''
      mkdir -p $out
      mv Contents/Home/* $out
      ''
    else
      oldAttrs.installPhase;
```

Let me know your thoughts - if either are open to fixing it that's great, if you don't have time but are willing to help me a little I'm happy to do it!

Thanks for your contributions already ❤️
