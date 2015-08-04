From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fc-match fails to match fonts set in fonts.defaultFonts
Date: Tue, 04 Aug 2015 18:17:01 +0000
Message-ID: <9110.c127698055@nixpkgs.nixlore.dev>
In-Reply-To: <9110@nixpkgs.nixlore.dev>
References: <9110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9110#issuecomment-127698055
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I'm afraid we might have a problem from the fact that within a _single_ `conf.d/` the file reading order is alphabetical, but we include several dirs and these aren't read "interleaved". I believe the split pushed now only changes order wrt. the "infinality" configs and not wrt. any upstream configs.

To truly interleave the reading, we'd have to join our system `conf.d` trees, e.g. by `buildEnv`. (However, I'm not yet certain if all should be joined, and it's probably impossible to join system and per-user config together.)
