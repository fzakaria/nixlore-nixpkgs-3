From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kernel-less profile/module in nixpkgs/nixos?
Date: Thu, 03 Jun 2021 19:39:05 +0000
Message-ID: <33940.c854127495@nixpkgs.nixlore.dev>
In-Reply-To: <33940@nixpkgs.nixlore.dev>
References: <33940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33940#issuecomment-854127495
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still would be desirable.

E.g. with Mobile NixOS we want to be able to manage the kernel ourselves, since the NixOS tooling assumes *a lot* (rightfully so) about the kernel. Being able to opt-out as a whole from those assumptions would increase the composability of NixOS as a whole.

Note that it could be an `internal` option, with the express drawback that this *understandably* breaks some part of the assumptions. As long as it introduces a method to drop the "NixOS managed" kernel from the configuration.
