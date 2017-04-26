From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add a fake uname implementation to the Linux stdenv (that returns hardcoded values)
Date: Wed, 26 Apr 2017 13:05:35 +0000
Message-ID: <25240.c297400741@nixpkgs.nixlore.dev>
In-Reply-To: <25240@nixpkgs.nixlore.dev>
References: <25240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25240#issuecomment-297400741
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That seems too complex and risky for very little gain. For Go you can set `GOHOSTARCH`, `GOARCH` and `GOARM` manually anyway to avoid the autodetection. And in fact you really have to set them to avoid impurities because the build system also tries to execute various floating point instructions and checks if a `SIGILL` was raised or not...

Coreutils seems a better place to hack.
