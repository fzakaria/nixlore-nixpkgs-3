From: "ThomasMader" <ThomasMader@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Init ldc at 1.3.0, fix bootstrap dmd build, fix dtools test, run dmd-testsuite in checkPhase and fix Foundation framework
Date: Fri, 15 Sep 2017 21:26:52 +0000
Message-ID: <28635.c329908203@nixpkgs.nixlore.dev>
In-Reply-To: <28635@nixpkgs.nixlore.dev>
References: <28635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28635#issuecomment-329908203
X-GitHub-Login: ThomasMader
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I highly doubt that because getpwnam_r would fail for a non existing username and the assert output would be "~root". (See https://github.com/dlang/phobos/blob/v2.067.1/std/path.d#L3086)
The build on Darwin works too but that has a different configuration for sure.
 (https://hydra.nixos.org/build/61092059)

I also have nix.useSandbox = true in my /etc/nixos/configuration.nix and that should enable the sandboxing if I build with nix-build no?
