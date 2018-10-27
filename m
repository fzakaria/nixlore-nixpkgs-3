From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] musl-utils: init at 1.1.20
Date: Sat, 27 Oct 2018 18:01:07 +0000
Message-ID: <49218.c433642208@nixpkgs.nixlore.dev>
In-Reply-To: <49218@nixpkgs.nixlore.dev>
References: <49218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49218#issuecomment-433642208
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The networking change looks good and can probably get merged right away.

But on "musl-utils" I think it makes sense to use ```pkgs.getent``` and ```pkgs.getconf``` instead in the default path. These should give you the right package based on what libc you are targeting:

https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/unix-tools.nix#L61-L70

I could be wrong, but I don't think there is any reason for iconv to be included in the default path. We probably need to also add a ```ldd``` package based on what libc you want (can use similar logic to libcChooser).
