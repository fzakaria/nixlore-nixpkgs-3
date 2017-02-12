From: "mguentner" <mguentner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GitLab (and few others) use nix store to keep passwords
Date: Sun, 12 Feb 2017 22:11:05 +0000
Message-ID: <18881.c279254816@nixpkgs.nixlore.dev>
In-Reply-To: <18881@nixpkgs.nixlore.dev>
References: <18881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18881#issuecomment-279254816
X-GitHub-Login: mguentner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

More rather interesting modules that leak a lot of information to the 0444/0555 /nix/store 🙈 🙉 🙊 
- cjdns (passwords):
https://github.com/NixOS/nixpkgs/blob/e5cefadef7995b3eafacaf6f1f9099da0f7ccf79/nixos/modules/services/networking/cjdns.nix
(also, ref #22637)
- wireguard (it even includes the private key 👿):
https://github.com/NixOS/nixpkgs/blob/e5cefadef7995b3eafacaf6f1f9099da0f7ccf79/nixos/modules/services/networking/wireguard.nix#L24
- mysql (root password)
https://github.com/NixOS/nixpkgs/blob/e5cefadef7995b3eafacaf6f1f9099da0f7ccf79/nixos/modules/services/databases/mysql.nix#L117
