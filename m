From: "ottidmes" <ottidmes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] configure the evaluation of modules in a modular way
Date: Sun, 02 Jun 2019 21:27:26 +0000
Message-ID: <51894.c498066820@nixpkgs.nixlore.dev>
In-Reply-To: <51894@nixpkgs.nixlore.dev>
References: <51894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51894#issuecomment-498066820
X-GitHub-Login: ottidmes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Although I still like the idea behind this PR, I am no longer in favor of the current implementation, because it makes the configuration less composable, e.g. you can no longer pass your configuration to a function that does something like this:
```nix
configuration: import <nixpkgs/nixos> { configuration = [ configuration ./other.nix ]; }
```
