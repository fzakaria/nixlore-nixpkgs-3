From: "berdario" <berdario@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add support for Windows in ansible
Date: Wed, 17 Jun 2015 22:21:50 +0000
Message-ID: <8349.c112968779@nixpkgs.nixlore.dev>
In-Reply-To: <8349@nixpkgs.nixlore.dev>
References: <8349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8349#issuecomment-112968779
X-GitHub-Login: berdario
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uhm, 

`nix-build ~/nixpkgs/ -E 'with import ./. {}; ansible.override { windowsSupport = false; }'`
gives me: `error: syntax error, unexpected $end, at "(string)":1:20`

Same thing for `nix-build ~/nixpkgs/ -E '(with (import ./. {}); ansible.override { windowsSupport = false; });'`

PS:
Nevermind, I figured it out that I needed to run it without the ~/nixpkgs argument, while inside ~/nixpkgs
