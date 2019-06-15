From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: arm-embedded GCC breaks Zephyr RTOS on nRF51 (Cortex-M0)
Date: Sat, 15 Jun 2019 03:01:32 +0000
Message-ID: <63143.c502329213@nixpkgs.nixlore.dev>
In-Reply-To: <63143@nixpkgs.nixlore.dev>
References: <63143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63143#issuecomment-502329213
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You should make sure the right gcc & binutils are being called. mkShell awkwardly has its own ld and cc. This can be done by putting them in "nativeBuildInputs". Note sure if this is causing the issue, just one thing to make sure is happening correctly. strip can be especially bad at breaking these things.
