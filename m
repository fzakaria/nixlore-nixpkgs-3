From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Extra arguments in `configuration.nix` with default values no longer work
Date: Tue, 21 Jul 2015 20:53:35 +0000
Message-ID: <7272.c123474184@nixpkgs.nixlore.dev>
In-Reply-To: <7272@nixpkgs.nixlore.dev>
References: <7272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7272#issuecomment-123474184
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wizeman Basically, you would have to do something similar to what you pasted a while ago in https://github.com/NixOS/nixpkgs/issues/7272#issuecomment-123427987 , except that instead of having it being named `extraArgs`, it would be named `specialArgs`.

oh … and I noticed that we would have to change the way we process arguments in `eval-config.nix`, to pass this new `specialArgs` to the lib.evalModules function.
