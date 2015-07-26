From: "nathanielbaxter" <nathanielbaxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipelight: Add support for 32 bit linux.
Date: Sun, 26 Jul 2015 14:00:42 +0000
Message-ID: <9000.c124991133@nixpkgs.nixlore.dev>
In-Reply-To: <9000@nixpkgs.nixlore.dev>
References: <9000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9000#issuecomment-124991133
X-GitHub-Login: nathanielbaxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Won't this break the 64bit build? "stdenv.cc" points to "gcc_multi" on 64bit and is the same as "stdenv_32bit.cc" on 32 bit, which is probably what you want as the built requirement.
