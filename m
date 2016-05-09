From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pypyPackages scripts are missing PYTHONPATH entries
Date: Mon, 09 May 2016 14:44:46 +0000
Message-ID: <15297.c217884997@nixpkgs.nixlore.dev>
In-Reply-To: <15297@nixpkgs.nixlore.dev>
References: <15297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15297#issuecomment-217884997
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for reporting. It's indeed only pypy's site-packages. Typically I test with `nix-shell`, and I noticed there it was the other way around: dependencies were in PYTHONPATH but not pypy's own site-packages.
