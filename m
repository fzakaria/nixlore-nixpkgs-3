From: "kampfschlaefer" <kampfschlaefer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Zero Hydra Failures for 16.09
Date: Mon, 05 Sep 2016 22:51:38 +0000
Message-ID: <18209.c244819034@nixpkgs.nixlore.dev>
In-Reply-To: <18209@nixpkgs.nixlore.dev>
References: <18209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18209#issuecomment-244819034
X-GitHub-Login: kampfschlaefer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar I think I know now why the container tests fail irregularly: It seems to be with the merge 509733a34393b5cb15dbb04ed597e069e08d345a (*) where the filesystem handling in stage1 and stage2 was changed. From what I gather, with the merge itself, even VMs like from qemu stopped working, but that seems to got fixed rather soon. But within the nixos containers its still broken.

Sadly my knowledge of these internals is not (yet) good enough to dive in and fix it in a timely manner. Maybe someone with more knowledge can take a look at it?

(*) cb4cd5d7f03a12cc53b1ce5bd83572786a5f6ab7 before that builds the container tests just fine.
