From: "nathanielbaxter" <nathanielbaxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia_x11: fix xorg glx missing lib regression
Date: Tue, 24 Feb 2015 12:17:59 +0000
Message-ID: <6546.c75746395@nixpkgs.nixlore.dev>
In-Reply-To: <6546@nixpkgs.nixlore.dev>
References: <6546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6546#issuecomment-75746395
X-GitHub-Login: nathanielbaxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree it's strange, but I can reproduce it on nixpkgs master, and this commit does fix it. I'm running the nixpkgs 3.19 kernel, so maybe that effects it? From the xorg log, it finds a libglx.so library provided by xorg instead of the nvidia one when it tries to ' LoadModule "glx" '. Regardless I'll have another look in the morning, thanks. :)
