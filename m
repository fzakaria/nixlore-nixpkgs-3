From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PackageKit daemon fails at startup because of missing libpk_backend_nix.so
Date: Fri, 18 Jan 2019 23:24:58 +0000
Message-ID: <49793.c455719633@nixpkgs.nixlore.dev>
In-Reply-To: <49793@nixpkgs.nixlore.dev>
References: <49793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49793#issuecomment-455719633
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backporting a7afcff928421b17c2c4b23ddd6e630c54f48854 to my 18.09-based machine didn't work. PackageKit still complains about not being able to load the `auto` backend.

I fixed it by setting the default backend to `test_nop` instead of `nix`.
