From: "bryanhonof" <bryanhonof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] isaacsim: init at 6.2.0
Date: Tue, 15 Dec 2026 16:10:15 +0000
Message-ID: <602107.r6355065867@nixpkgs.nixlore.dev>
In-Reply-To: <602107@nixpkgs.nixlore.dev>
References: <602107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602107#pullrequestreview-6355065867
X-GitHub-Login: bryanhonof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The code itself looks fine to me. I don't have to means to test it on actual NVIDIA hardware right now. But I'm trusting you've tried launching it.

One question I would have, is regarding the extensions. If I understand it correctly, you just ship Isaac Sim + a bunch of extensions by default. And adding new extensions through the GUI isn't possible due to the read-only nature of the store. Correct? If so, would it make sense to package all those extensions separately in the future? That way we can have a similar interface to how Python has `python3.withPackages ...`. And it'd also allow us to build and package custom extensions using Nix.
