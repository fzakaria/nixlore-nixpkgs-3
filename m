From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: disable fragile tests on darwin
Date: Sun, 08 Jan 2017 16:24:46 +0000
Message-ID: <21741.c271161323@nixpkgs.nixlore.dev>
In-Reply-To: <21741@nixpkgs.nixlore.dev>
References: <21741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21741#issuecomment-271161323
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Your first paragraph goes the other direction, too. To be clear, I think your feedback had definitely valid elements and your experience with Nix means that it's worth paying attention to. What I objected to is the attempt to justify opinion with falsehoods. The point about the fragility of patch files, for instance, is useful. I think that for something that doesn't impact correctness, I'd rather have a robust fix whose unlikely failure either results in a build failure or a useless-but-hamless build step (ie the regex no longer matches, but upstream changes fixed the problem).

Likewise, "Is this a place where `substituteInPlace` makes sense?" is a good question. That helper is good for variable substitution, but for slightly more complex matching it is not. Saying that using the inappropriate choice is justified because it is used more often than `sed` is just dishonest. I appreciate the distaste for `sed` syntax, and am definitely sympathetic to that argument! I'm sorry this exchange was so fractious, it took hours before the PR spent on irc getting it sorted. I am glad to hear that a patch is happening.
