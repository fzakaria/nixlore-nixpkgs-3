From: "eli-schwartz" <eli-schwartz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] weechat: 2.6 -> 2.7
Date: Sun, 15 Dec 2019 01:40:58 +0000
Message-ID: <75307.c565769108@nixpkgs.nixlore.dev>
In-Reply-To: <75307@nixpkgs.nixlore.dev>
References: <75307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75307#issuecomment-565769108
X-GitHub-Login: eli-schwartz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Incidentally, php and javascript aren't "suddenly enabled by default". This hit archlinux too, and the actual cause is https://github.com/weechat/weechat/commit/bff40e4c26817a129ae020c5bc4e51fd5d8476f0 which caused optional dependencies which are switched on by default, to raise a fatal error instead of being disabled if their required build dependencies are missing.

You can go take a look here to see whether the two *.js scripts and completely nonexistent *.php scripts are worth supporting. https://weechat.org/scripts/stable/sort/language/
