From: "mdaiter" <mdaiter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencv3: added CUDA 8.0 specific patches
Date: Wed, 23 Nov 2016 15:51:00 +0000
Message-ID: <20631.c262552913@nixpkgs.nixlore.dev>
In-Reply-To: <20631@nixpkgs.nixlore.dev>
References: <20631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20631#issuecomment-262552913
X-GitHub-Login: mdaiter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@joachifm, with the addition of CUDA 8.0 to nixpkgs, the OpenCV 3.1.0 build cannot detect the appropriate PTX code to generate for graphics cards with a Compute Capability past 3.5. With this specific commit, the system can detect the appropriate version to compile with. Should we really force people to pull from upstream specifically to gain this capability?

I'm just worried about people downloading CUDA 8.0 with a Pascal card, downloading the current OpenCV 3 derivation, overriding the package to enable CUDA, and then complaining that the algorithms/GPU bindings don't work.
