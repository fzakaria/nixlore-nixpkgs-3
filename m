From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] meta: Don't bypass unsupported platforms with allowBroken.
Date: Mon, 09 Apr 2018 18:01:51 +0000
Message-ID: <38639.c379840620@nixpkgs.nixlore.dev>
In-Reply-To: <38639@nixpkgs.nixlore.dev>
References: <38639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38639#issuecomment-379840620
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While I kind of agree, the primary use-case for allowBroken on darwin is to bypass `meta.platforms = stdenv.lib.platforms.linux` for packages that work fine. It's pretty tricky to override platforms without allowing unsupported packages.
