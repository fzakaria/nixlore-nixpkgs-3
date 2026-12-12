From: "dmfrpro" <dmfrpro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fastrpc: init at 1.0.10
Date: Sat, 12 Dec 2026 04:52:01 +0000
Message-ID: <595228.c7644782838@nixpkgs.nixlore.dev>
In-Reply-To: <595228@nixpkgs.nixlore.dev>
References: <595228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595228#issuecomment-7644782838
X-GitHub-Login: dmfrpro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212045201.9uoeuV6u-2aEhYobNnDl1ltoPEjSwsF6JsRjyBf2Euk@z>

Hello, fyi this package (I wanted to package it myself but you did this first haha) will require additional patching for local inference stack and successful hardware tests, starting from fixing their udev rules with syntax errors
https://github.com/dmfrpro/glymur-hardware/commit/3768bbf7b2c7e28cc46ea16fb4944f39d17466d5

Also this is still unresolved: https://github.com/qualcomm/fastrpc/issues/377#issuecomment-6448751906 - I tested on the latest BIOS 314 on my ux3607oa and it seems this firmware bug isn't fixed.

Third, a nixos module will be required as well: https://github.com/dmfrpro/glymur-hardware/commit/6a577053c2e4a8b0dc9fc5063f50e5f32a3ca211

Could you please add me (dmfrpro) as a second maintainer? I would also like to cooperate on upstreaming a lot of stuff, I'm currently working on qcom-va-api  driver upstreaming with CDSP support (which fixitFoundry doesn't cover rn) and Hexagon toolchain stack (aiming for llama-cpp-hexagon package built fully from source). Ping me in case you package something related to qualcomm hardware, especially X2 Elite laptops, I will review your PRs

FYI: https://github.com/dmfrpro/glymur-hardware - here I maintain a downstream hardware adaptation
FYI: https://github.com/burk3/glymur-flake - this guy packaged initial heaxgon inference stack but this needs future work as well, there's also additional interesting libcamera patches for Hm1092 sensor

If you have a discord server or anything like this for discussing glymur upstreaming status - i'd like to join
