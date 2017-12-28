From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] darwin.Libsystem: export i386 symbols
Date: Thu, 28 Dec 2017 15:59:29 +0000
Message-ID: <23432.c354310566@nixpkgs.nixlore.dev>
In-Reply-To: <23432@nixpkgs.nixlore.dev>
References: <23432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23432#issuecomment-354310566
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aflatter
Thank you. I could *not* reproduce exactly your error on my system, but I think their build breaks because they want to compile with  ```-arch i386``` and this PR could fix that. On the other hand I find it suspicious that it works for you when you use interactive shell (notably you then drop the ```export PATH="$GEM_HOME/bin:$PATH"```). Perhaps there is an impurity in your process that causes the overall problem. I think the way to solve your problem would be to try to implement ```scrypt``` as a nix package, perhaps with some hacks to disable i386 build (I assume that is not crucial for it to work properly).
