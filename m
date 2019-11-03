From: "cleverca22" <cleverca22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Initial implementation of vc4 cross-compile
Date: Sun, 03 Nov 2019 03:04:29 +0000
Message-ID: <72657.c549100761@nixpkgs.nixlore.dev>
In-Reply-To: <72657@nixpkgs.nixlore.dev>
References: <72657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72657#issuecomment-549100761
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gist.github.com/c9e89ceaadba96f1969bc8eeab8ba532
and `nix-build -I nixpkgs=../../nixpkgs-vc4/ --argstr linker sram -A helloworld` will create a `result/hello.bin`
if you copy that to `bootcode.bin` on an SD card, and pop it into a raspberry pi, it will print `Hello world!` out the serial port at 115200 baud

`nix-build -I nixpkgs=../../nixpkgs-vc4/ -A testit` will also build a simulator, and run the code inside it
