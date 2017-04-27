From: "nyarly" <nyarly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Quoting "$vars" in xsession
Date: Thu, 27 Apr 2017 16:19:13 +0000
Message-ID: <25199.c297765443@nixpkgs.nixlore.dev>
In-Reply-To: <25199@nixpkgs.nixlore.dev>
References: <25199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25199#issuecomment-297765443
X-GitHub-Login: nyarly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On the one hand, I can't see how Nix would depend on erroneous shell splitting; worse: I have no idea to determine that.

What I was thinking though: I would have preferred to start this process by overriding my local definition of xession, but the file is defined in the module. Would it make sense to extract it out to a package that could be overridden more easily, especially since its one of those places that a lot of system configuration happens?

Alternatively, if there's a way to override (or overlay?) modules, that would be great, and I'd've done that in a heartbeat if I understood how.
