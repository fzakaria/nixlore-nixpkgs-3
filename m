From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Using python.withPackages with nixpkgs-overlays does not work
Date: Thu, 15 Feb 2018 14:56:13 +0000
Message-ID: <26487.c365951435@nixpkgs.nixlore.dev>
In-Reply-To: <26487@nixpkgs.nixlore.dev>
References: <26487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26487#issuecomment-365951435
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For anybody wondering why their python-overlays don't show up in the search `nix-env -qaP` or `nix search`
You should use: 
```
pythonPackages = super.recurseIntoAttrs (python.pkgs);
```
