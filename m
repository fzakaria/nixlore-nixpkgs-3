From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chrootenv: breaks when root contains broken symlink
Date: Fri, 29 Dec 2017 00:57:53 +0000
Message-ID: <33106.c354382143@nixpkgs.nixlore.dev>
In-Reply-To: <33106@nixpkgs.nixlore.dev>
References: <33106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33106#issuecomment-354382143
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You are not bugging me, I'm happy to work with chrootenv, and thank you a lot for your work. And excuse me for my sloppiness: you are right, it does list `./bin/sh`, in which case I'm not  sure why it doesn't `rm -r /` all user files, even when run as root.

And yes, `st_dev` is the same in chrootenv root and its bind mounts, which is bad.
