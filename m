From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] weechat: seperate weechat-unwrapped from wrapper
Date: Thu, 18 Oct 2018 07:39:26 +0000
Message-ID: <44102.c430907166@nixpkgs.nixlore.dev>
In-Reply-To: <44102@nixpkgs.nixlore.dev>
References: <44102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44102#issuecomment-430907166
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>So the original reason for this was to avoid large closures, correct?

Yes.

>I assume most distros would just ship with every possible language weechat supports but that could be huge.


Most distros would build separate binary plugin packages from a single source package and install them into a single shared namespace like `/usr/lib/weechat`. But we can't do that in nix :D
