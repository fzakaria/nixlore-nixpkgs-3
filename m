From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Running heavy tests that want servers in checkPhase
Date: Sun, 10 Mar 2019 17:46:11 +0000
Message-ID: <57250.c471327608@nixpkgs.nixlore.dev>
In-Reply-To: <57250@nixpkgs.nixlore.dev>
References: <57250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57250#issuecomment-471327608
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What might work is to look at [what the mysql NixOS service does](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/databases/mysql.nix#L279), and to replicate that in the Nix build. The only potential problem I see is that mysql might want to run as root.
