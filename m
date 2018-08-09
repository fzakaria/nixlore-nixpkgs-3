From: "tkerber" <tkerber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] astroid: 0.11.1 -> 0.13
Date: Thu, 09 Aug 2018 10:52:42 +0000
Message-ID: <44226.c411718240@nixpkgs.nixlore.dev>
In-Reply-To: <44226@nixpkgs.nixlore.dev>
References: <44226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44226#issuecomment-411718240
X-GitHub-Login: tkerber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't see that much of an issue with vim being a default dependency, and I do think there is value in having functional default behaviour. One thing I'm not sure about is the specific version of vim? I'd also note that EDITOR is often set to a terminal-only editor, in which case it's non-trivial to have sensible behaviour, as it would have to a) decide if EDITOR is graphical or not, and b) if not, decide which terminal emulator to launch it in.

If this continues to be a concern, then maybe split the PR into a version update and adding vim as a dependency, so that at least the security-critical update can be used?
