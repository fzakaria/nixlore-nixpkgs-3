From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] comedilib: init at 0.11.0
Date: Sat, 23 May 2020 22:55:23 +0000
Message-ID: <84243.c633150858@nixpkgs.nixlore.dev>
In-Reply-To: <84243@nixpkgs.nixlore.dev>
References: <84243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84243#issuecomment-633150858
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you intend to use `lib/python3.7/site-packages/comedi.py` for gnuradio?

I noticed it's not contained in `find $(nix-build -E "with import <nixpkgs> {};python3.withPackages (_: [comedilib])" -I nixpkgs=$PWD)/lib/ | grep comedilib`, so you might need to move things from `$out/${python.sitePackages}/*` into a separate folder.
