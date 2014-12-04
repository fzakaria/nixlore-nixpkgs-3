From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] CRAN R packages, rewritten
Date: Thu, 04 Dec 2014 14:21:10 +0000
Message-ID: <5078.c65637906@nixpkgs.nixlore.dev>
In-Reply-To: <5078@nixpkgs.nixlore.dev>
References: <5078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5078#issuecomment-65637906
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@taku0, there is one more thing: I'm still worrying about the `flock` thing in our generic builder. Nix generally runs those builds in a specifically set-up chroot environment, and it's hard to see for me how multiple xvfb-run instances running in parallel could possibly affect each other. What exactly is the problem that you were experiencing and why did the `-a` switch not alleviate it?
