From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cmus: MPRIS is disabled
Date: Thu, 07 Mar 2019 11:14:07 +0000
Message-ID: <56813.c470486913@nixpkgs.nixlore.dev>
In-Reply-To: <56813@nixpkgs.nixlore.dev>
References: <56813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56813#issuecomment-470486913
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From the nixpkgs manual under the nativeBuildInputs:

> But since these packages only are guaranteed to be able to run then (at build time), they shouldn't persist as run-time dependencies.

We want systemd as a runtime dependency so this states we should not use nativeBuildInputs. I added the "(at build time)" for context.

So why does your code work? The very next sentence might explain that:

> This isn't currently enforced, but could be in the future.

Make sense?
