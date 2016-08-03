From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Hardened compiler flags by default
Date: Wed, 03 Aug 2016 08:35:55 +0000
Message-ID: <12895.c237177327@nixpkgs.nixlore.dev>
In-Reply-To: <12895@nixpkgs.nixlore.dev>
References: <12895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12895#issuecomment-237177327
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Both @globin and myself are and will be working hard to get this into 16.09. We're just fixing the last small problems, primarily with new or updated packages.

The amount of packages failing in this PR compared to master is very low (~50) and consist mostly of random build failures (out of memory, out of space, unknown segmentation faults). There are also a few weird problems like some packages failing to find headers that need some deeper investigation. See 
https://hydra.nixos.org/eval/1285992?compare=trunk#tabs-now-fail.

If we can't get this into 16.09 we will continue to maintain this patchset as a fork on Github because we have a strong opinion on using these hardening flags - like almost every other distribution. But if we can't get consensus or feedback how to move forward here we will probably abandon trying to get this merged.

How can we get more people to review this? Maybe an email to the mailing list? The diff is probably too big to fully review, but then again it's mostly the API and the changes to cc-wrapper that I'm concerned about.
