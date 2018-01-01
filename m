From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chrootenv: breaks when root contains broken symlink
Date: Mon, 01 Jan 2018 01:35:10 +0000
Message-ID: <33106.c354632387@nixpkgs.nixlore.dev>
In-Reply-To: <33106@nixpkgs.nixlore.dev>
References: <33106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33106#issuecomment-354632387
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh yes - I don't think this is reproducible on master at all. I only remain curious why this would occur at all in the first place. It seems `FTW_MOUNT` is not doing what its name implies, and `atexit` firing in the child as well as  the parent caused the issue (the child may inherit the callbacks if it doesn't reach successful http://man7.org/linux/man-pages/man3/exec.3.html invocation AFAICT?).

In any case - thank you for your patience, fixing this and all your work on steam (and all other nixpkgs work) :-) It's very much appreciated!
