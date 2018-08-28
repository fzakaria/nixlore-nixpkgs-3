From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't upgrade from 17.03
Date: Tue, 28 Aug 2018 07:24:36 +0000
Message-ID: <45685.c416478852@nixpkgs.nixlore.dev>
In-Reply-To: <45685@nixpkgs.nixlore.dev>
References: <45685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45685#issuecomment-416478852
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You will need to upgrade to a newer version of nix in order for it to succesfully parse nixpkgs. There's different ways to go about this, but one simple way is to upgrade to 17.09 before upgrading to 18.03.

Another alternative is to directly realize (`nix-store --realize`) a newer (2.x) nix with which to build nixos-install and finally upgrade your system.
