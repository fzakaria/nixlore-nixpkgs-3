From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swig: fix cross compilation
Date: Wed, 19 Dec 2018 08:02:09 +0000
Message-ID: <51172.c448503679@nixpkgs.nixlore.dev>
In-Reply-To: <51172@nixpkgs.nixlore.dev>
References: <51172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51172#issuecomment-448503679
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An more general solution for the problem could be to have a build support hook that puts the right binary/variant in the PATH. Which means that pcre-config in `$dev/bin` remains the original one, but when we add it as a buildInput it would add a build-nativet to `$PATH`. llvm-config has the same problem but is a complex executable that cannot be easily re-implemented.
