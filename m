From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] palemoon: init at 27.0.3
Date: Tue, 10 Jan 2017 16:38:06 +0000
Message-ID: <21726.c271626264@nixpkgs.nixlore.dev>
In-Reply-To: <21726@nixpkgs.nixlore.dev>
References: <21726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21726#issuecomment-271626264
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, nice!

I now know what went wrong.

`config.status` is written in Python and uses `virtualenv`. It has a `#!` line referencing the local copy of Python. The shell script is executed by shell and only the first 80 bytes are read. Of course, the path to `python` is way longer than 80 characters. So the interpreter as read doesn't exist.

Apparently, Linux kernel sometimes limits the length in case of direct `execve` at 128 bytes, which may still be not enough… Not sure what is the most convenient way of patching this.
