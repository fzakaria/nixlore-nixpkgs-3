From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux module handling: support kernels without modules
Date: Fri, 06 Apr 2018 10:50:55 +0000
Message-ID: <38470.c379218623@nixpkgs.nixlore.dev>
In-Reply-To: <38470@nixpkgs.nixlore.dev>
References: <38470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38470#issuecomment-379218623
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that special-casing no-modules kernels sounds natural, because even if we create the modules directory during the kernel build, some tool will expect to have `modules.alias.bin` so maybe it is better to special case than to maintain a perfect empty mockup of the module-related things.
