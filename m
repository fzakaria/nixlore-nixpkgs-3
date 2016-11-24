From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "callPackage /dir/with-trailing-slash/ {}" throws misleading error
Date: Thu, 24 Nov 2016 19:27:56 +0000
Message-ID: <20621.c262835232@nixpkgs.nixlore.dev>
In-Reply-To: <20621@nixpkgs.nixlore.dev>
References: <20621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20621#issuecomment-262835232
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like the lexer could be amended to slurp up the trailing slash rather than emitting a new token, since there's zero legitimate reasons to have a path followed by a division symbol. Either way this is a Nix issue, not a nixpkgs one.

> On Nov 24, 2016, at 14:25, cleverca22 <notifications@github.com> wrote:
>
> yeah, its trying to divide a path by a set, i've run into this a few times as well
>
> —
> You are receiving this because you commented.
> Reply to this email directly, view it on GitHub, or mute the thread.
>
