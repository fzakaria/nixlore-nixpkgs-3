From: "apeyroux" <apeyroux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Running terraform in nix-shell is too slow
Date: Tue, 30 Oct 2018 17:33:31 +0000
Message-ID: <49285.c434397793@nixpkgs.nixlore.dev>
In-Reply-To: <49285@nixpkgs.nixlore.dev>
References: <49285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49285#issuecomment-434397793
X-GitHub-Login: apeyroux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I try with this code :
```nix
with import <nixpkgs> {};
stdenv.mkDerivation {
  name = "terraform-environment";
  buildInputs = [
    nix-prefetch-git
    git
    nixops
    (terraform_0_11.withPlugins (plugins: [
      plugins.packet
      plugins.local
      plugins.aws
      plugins.dns
      plugins.rabbitmq
    ]))
 ];
}
```
and `nix-shell --pure  ./terraformshell.nix -I nixpkgs=$HOME/src/nixpkgs`

I test with https://www.terraform.io/intro/examples/index.html (AWS plugin) and it does not take several seconds for me.
