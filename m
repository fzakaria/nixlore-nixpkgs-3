From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildGoPackage: use $out instead of $bin
Date: Sun, 19 Apr 2020 16:59:35 +0000
Message-ID: <85535.c616182711@nixpkgs.nixlore.dev>
In-Reply-To: <85535@nixpkgs.nixlore.dev>
References: <85535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85535#issuecomment-616182711
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can we alias out to bin for backward compatibility?

It could be a symlink I think. However I suspect most of the breakages occur in the build expressions itself because `$bin` needs to be changed to `$out`.
