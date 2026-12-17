From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker: scripts should all be patches for running on the host
Date: Thu, 17 Dec 2026 15:04:42 +0000
Message-ID: <603662.c7810232973@nixpkgs.nixlore.dev>
In-Reply-To: <603662@nixpkgs.nixlore.dev>
References: <603662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603662#issuecomment-7810232973
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thanks for the fix.

For stable branch I think we just revert rather than fix since the fix might trigger other bugs.

I dont do cross so my ability to review this is limited. Is there anything that can be improved upstream side ?

Sometimes I see `stdenv.canExecute .,..` stuff. Could withManpage depend on that maybe ? ie `withManpage = stdenv.canExecute` and so you wont have manpages in cross ? Not saying it's better, maybe less brittle as it would not depend on upstream Makefile implementation. Drawback is you wont get manpages on cross.
