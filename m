From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PackageKit daemon fails at startup because of missing libpk_backend_nix.so
Date: Mon, 05 Nov 2018 17:21:41 +0000
Message-ID: <49793.c435958997@nixpkgs.nixlore.dev>
In-Reply-To: <49793@nixpkgs.nixlore.dev>
References: <49793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49793#issuecomment-435958997
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So there once was a PackageKit backend for Nix but it broke with the update to Nix 2.0. I haven't had time to fix it yet.

You should try commenting out this line in the packagekit service:

https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/misc/packagekit.nix#L13

I think it's just pulling that value.
