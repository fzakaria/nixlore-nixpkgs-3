From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-cbindgen: 0.13.1 -> 0.13.2
Date: Sat, 04 Apr 2020 10:55:26 +0000
Message-ID: <83247.c609011148@nixpkgs.nixlore.dev>
In-Reply-To: <83247@nixpkgs.nixlore.dev>
References: <83247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83247#issuecomment-609011148
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having built my own patched Firefox for ages, I see this sort of build failure all the time. A good signal it’s a memory issue is to build with fewer cores (`--option cores`). If it works with fewer cores, it was probably a memory issue. (With other packages, this would be more a sign of parallelism bugs, but with Firefox, it’s usually memory. We can be somewhat confident of that by using a smaller but still large number of cores. For example, I usually get a build failure with 48 cores, but it’s always fine with 24.)
