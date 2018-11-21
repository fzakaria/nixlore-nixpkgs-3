From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gettext: remove cross suffix from envHook
Date: Wed, 21 Nov 2018 16:09:09 +0000
Message-ID: <50881.c440721374@nixpkgs.nixlore.dev>
In-Reply-To: <50881@nixpkgs.nixlore.dev>
References: <50881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50881#issuecomment-440721374
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The short answer is our gettext needs to be extended with this concept, rather than abandoning it. Don't worry, it should just be a simple wrapper script. I'm surprised that build even uses gettext since so binaries are produced. That should be investigated too. There may also be an opportunity to patch the fonts to fox the same issue. (I'm also improving cross support for meson, but as gettext doesn't seem to be automatically handled by it, at least in this case without C code (right?), I don't that that will help just yet.)
