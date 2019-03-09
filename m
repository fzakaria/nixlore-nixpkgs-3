From: "ThomasMader" <ThomasMader@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clang does not add executable rights to an existing output file on macOS
Date: Sat, 09 Mar 2019 20:23:50 +0000
Message-ID: <57120.c471218893@nixpkgs.nixlore.dev>
In-Reply-To: <57120@nixpkgs.nixlore.dev>
References: <57120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57120#issuecomment-471218893
X-GitHub-Login: ThomasMader
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just to show that it is indeed the linker. Decoupling the object creation from the linker step.

```
clang -c executableTest.c
ld -o executableTest executableTest.o -lSystem
```

Installing clang with `nix-env -i clang` and trying `clang -v executableTest.c -o executableTest` works because in this case clang uses the system linker of macOS.
This is strange as it is not a pure environment.
