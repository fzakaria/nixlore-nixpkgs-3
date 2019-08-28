From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Access system level option from profile level overlays
Date: Wed, 28 Aug 2019 21:11:23 +0000
Message-ID: <67636.c525924315@nixpkgs.nixlore.dev>
In-Reply-To: <67636@nixpkgs.nixlore.dev>
References: <67636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67636#issuecomment-525924315
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

![Screenshot from 2019-08-28 17 08 19](https://user-images.githubusercontent.com/28888242/63892799-74a96480-c9b6-11e9-8252-fb3348666d1f.png)

For `nix repl` you'd need to use `nix repl "<nixpkgs/nixos>"` to bring in the current nixos config.

> idk something like being able to define shared.isMyDesktopPc or shared.anything
and access it from anywhere (nix-env overlays) would also be nice

That sounds like nixos modules, and `shared.isMyDesktopPc` is an option that you could access. It would have differing values depending on which value a host has declared. You could access that value from `config`.
