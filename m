From: "alexeymuranov" <alexeymuranov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [nixos] Cannot set password after turning off users.mutableUsers
Date: Tue, 26 Aug 2014 12:36:49 +0000
Message-ID: <3788.c53413535@nixpkgs.nixlore.dev>
In-Reply-To: <3788@nixpkgs.nixlore.dev>
References: <3788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3788#issuecomment-53413535
X-GitHub-Login: alexeymuranov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMO it would be nice to be able to leave passwords out of the deterministic system configuration model and to manage them with `passwd` even with immutable users.

I think that user passwords are an independent aspect of the system, and changing a password (which is by the way an atomic operation) does not really require rebuilding the system.  In some sense, the whole system can be seen as the "direct sum" of the choice of passwords and the rest :).
