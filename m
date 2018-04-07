From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Yakuake: fails to launch when installed as user and as part of system configuration
Date: Sat, 07 Apr 2018 06:11:23 +0000
Message-ID: <38455.c379435459@nixpkgs.nixlore.dev>
In-Reply-To: <38455@nixpkgs.nixlore.dev>
References: <38455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38455#issuecomment-379435459
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ nix-store -qR $(nix-build -A yakuake)  | grep kglobal
/nix/store/9w68r1r8670dj4imm3qxql8ql6plp74m-kglobalaccel-5.44.0
/nix/store/ygp3fbs8mz304kxickzidgdwbc9af9g8-kglobalaccel-5.44.0-bin
/nix/store/yvflvgqs68kfsfyy4s15ns4pbdfq4wlq-kglobalaccel-5.44.0-dev
```
shows it has a runtime dependency on `kglobalaccel`. What I think what you are encountering is then:
> When testing applications in Nixpkgs, it is a common practice to build the package with nix-build and run it using the created symbolic link. This will not work with Qt applications, however, because they have many hard runtime requirements that can only be guaranteed if the package is actually installed. To test a Qt application, install it with nix-env or run it inside nix-shell.

https://nixos.org/nixpkgs/manual/#ssec-qt-applications
