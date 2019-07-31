From: "HappyEnt" <HappyEnt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chicken scheme doesn't work out of the box
Date: Wed, 31 Jul 2019 14:13:13 +0000
Message-ID: <65270.c516866952@nixpkgs.nixlore.dev>
In-Reply-To: <65270@nixpkgs.nixlore.dev>
References: <65270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65270#issuecomment-516866952
X-GitHub-Login: HappyEnt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem seems to be at
https://github.com/NixOS/nixpkgs/blob/3c9cea748297b78fc90de3ed5b60a9d03842bda9/pkgs/development/compilers/chicken/5/chicken.nix#L25-L26
https://github.com/NixOS/nixpkgs/blob/3c9cea748297b78fc90de3ed5b60a9d03842bda9/pkgs/development/compilers/chicken/5/chicken.nix#L40-L44


Setting `VARDIR=$(out)/lib` and removing the manual movement of the files from `postInstall` fixes it for me. Is there a reason why it should first be installed into `var/lib`?
