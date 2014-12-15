From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Create service abstraction layer (proposal, prototype)
Date: Mon, 15 Dec 2014 05:33:21 +0000
Message-ID: <5246.c66951714@nixpkgs.nixlore.dev>
In-Reply-To: <5246@nixpkgs.nixlore.dev>
References: <5246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5246#issuecomment-66951714
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @nbp honestly, changing init system is not a burden even in the current stage. upstart -> systemd translation is straightforward. But I feel adding an abstract layer makes services more "standard".

Well, a global transition with the minorities losing is one thing (and
easier to maintain); sharing _the same_ code base in a way that makes 
trivial for a part of users to switch without anyone noticing is another
feature.

I looked at just extracting service definitions from our current NixOS
service modules: it is not straightforward without a rewrite of the
NixOS code (and as this PR is a smaller change than I would spec, so I
use ad-hoc code for transition time and would like this change as a long
term solution).
