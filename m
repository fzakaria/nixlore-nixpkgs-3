From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Investigate system(3) without /bin/sh
Date: Thu, 11 Jan 2018 07:04:59 +0000
Message-ID: <1434.c356844867@nixpkgs.nixlore.dev>
In-Reply-To: <1434@nixpkgs.nixlore.dev>
References: <1434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1434#issuecomment-356844867
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right. I forgot to say that this is on non-NixOS. Setting up sandbox / multi-user builds on non-NixOS currently requires more setup, so I've opted for single-user mode and fixing all impurities in the builds instead. (I have one NixOS machine with sanboxing as reference. The other machines run Ubuntu and I don't control them.) Now the builds are pure, except for Nix itself!

Even if sandboxing setup becomes trivial, it will only affect builds, not runtime. So /bin/sh is still an issue.
