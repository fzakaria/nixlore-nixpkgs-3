From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Linking frameworks on macOS fails in sandboxed mode
Date: Mon, 28 May 2018 19:38:38 +0000
Message-ID: <41099.c392592297@nixpkgs.nixlore.dev>
In-Reply-To: <41099@nixpkgs.nixlore.dev>
References: <41099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41099#issuecomment-392592297
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, that looks like something different. Builds on hydra have always been using the daemon and build users, however on darwin /tmp is global and not namespaced per user. This means if a build runs as nixbld1 and writes to `/tmp/foo` it will fail afterwards if it runs as a different user like nixbld2 since the file already exists and is owned by the another user.
