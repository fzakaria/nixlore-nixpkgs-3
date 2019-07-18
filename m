From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: build iris
Date: Thu, 18 Jul 2019 18:16:17 +0000
Message-ID: <65017.c512928521@nixpkgs.nixlore.dev>
In-Reply-To: <65017@nixpkgs.nixlore.dev>
References: <65017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65017#issuecomment-512928521
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@colemickens Was iris built before https://github.com/NixOS/nixpkgs/pull/63912? If so, we definitely should make sure it stays the same. Otherwise, though, I would prefer to defer to what mesa includes by default. The alternative is that you can build these drivers yourself and add them to opengl extraPackages:

```
{ pkgs, ... }:
let
  iris = (pkgs.mesa.override {
    galliumDrivers = ["iris"];
    driDrivers = [];
    vulkanDrivers = [];
  });
in {
  hardware.opengl.extraPackages = [ iris ];
}
```
