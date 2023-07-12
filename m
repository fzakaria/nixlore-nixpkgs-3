From: "kubkon" <kubkon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibc.static breaks gcc
Date: Wed, 12 Jul 2023 18:44:57 +0000
Message-ID: <59267.c1633036454@nixpkgs.nixlore.dev>
In-Reply-To: <59267@nixpkgs.nixlore.dev>
References: <59267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59267#issuecomment-1633036454
X-GitHub-Login: kubkon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have encountered the same issue while working on TLS general dynamic model in Zig's zld linker. It seems that with `glibc.static` the linker ends up receiving both static and dynamic version of glibc resulting in link errors (if you're lucky), or worse, in loader errors.
