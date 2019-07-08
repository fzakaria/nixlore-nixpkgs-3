From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpp-utilities: init at 4.17.1
Date: Mon, 08 Jul 2019 22:15:45 +0000
Message-ID: <64453.c509412133@nixpkgs.nixlore.dev>
In-Reply-To: <64453@nixpkgs.nixlore.dev>
References: <64453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64453#issuecomment-509412133
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update: I've removed the outputs' split - there's only `out` now. The problem is that the `.cmake` files in `$out/share/c++utilities/` point to paths with `../../../` and I don't think it would would have been safe / easy to use `sed` and hardcode `$dev` instead. I don't know `cmake` syntax good enough to know how to do it.

But indeed, this makes the package be a bit big in terms of disk size because of the headers and every file that's not a shared library in it's output. If anyone has any suggestions / ideas, I'm all ears.

Besides this small imperfectness, I think it's ready for others to test.
