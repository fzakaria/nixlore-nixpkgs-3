From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/testing: add Rewind VM as a test driver
Date: Thu, 24 Dec 2026 15:04:36 +0000
Message-ID: <606353.r6497845933@nixpkgs.nixlore.dev>
In-Reply-To: <606353@nixpkgs.nixlore.dev>
References: <606353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606353#pullrequestreview-6497845933
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm a bit torn on this and I'd be curious what other @nixos/test-driver folks think: yes, rewindvm is a cool technology and I'll try it out in the next days to understand it better.

At the same time, I'm wondering if having an out-of-tree flake + module is the healthier way to get people going.

The test-driver has gained a lot of patches over the past and I feel like there's some things we need to get in order before adding more large features - like a full-blown new backend - to it. Examples are unifying the qemu-vm wrapper again, fixing the backdoor and Raito has done some interesting work in refactoring the Machine class into smaller building blocks in a POC that I'd like to see being applied to this codebase.

In fact that's surprisingly easy to do, there's prior art from the applicative systems folks: https://github.com/applicative-systems/nix-and-match
