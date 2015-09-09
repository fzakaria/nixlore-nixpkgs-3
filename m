From: "samuelrivas" <samuelrivas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update argyllcms
Date: Wed, 09 Sep 2015 14:13:25 +0000
Message-ID: <9691.c138922522@nixpkgs.nixlore.dev>
In-Reply-To: <9691@nixpkgs.nixlore.dev>
References: <9691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9691#issuecomment-138922522
X-GitHub-Login: samuelrivas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Two problems.

First, the author has limited storage in the server, so he is not willing to keep all versions around and keeps only a subset of them. I could check with 1.8.2 and see if it still builds, but 1.8.1 is gone forever. Anyway, to be safe we would need to host the version that we depend on in some kind of mirror. Is there anything I could use or should I set up my own?

Second, the server rejects curl with 406 now. Apparently there is nothing the author could do to fix that (it is externally hosted), but it means that nix will not be able to pull the source, even if it is there. That could be solved by a separate mirror too.

Another issue is that the author doesn't seem to be very keen on the idea of packaging, so he is not terribly enthusiastic about helping out. He is being very reasonable in the conversation, though, but given all this issues I am thinking of just dropping this PR, I can build locally anyway.
