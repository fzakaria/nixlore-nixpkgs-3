From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: specify that *Flags are string lists
Date: Thu, 03 Sep 2015 15:25:46 +0000
Message-ID: <9607.c137485011@nixpkgs.nixlore.dev>
In-Reply-To: <9607@nixpkgs.nixlore.dev>
References: <9607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9607#issuecomment-137485011
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To elaborate my opinion: I feel that _logically_ `*Flags` have "list of string flags" type, so our first effort should be spent at abstracting them as "lists of string flags", and only if that effort is too big/complicated we may decide to do otherwise. That effort includes promoting usage of correct types (while https://github.com/NixOS/nix/issues/14 is not yet there ^_^), although explanation of caveats might be needed -- so a better way may be adding "Internally it's converted into a string separated with spaces" note. Also that effort may include (in some future) representing these lists as Bash (or other shell) arrays -- sounds good (if we don't talk about compatibility), but that's out of range of this PR.
