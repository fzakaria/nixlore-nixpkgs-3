From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Emacs as a service: set EDITOR in tty and set VISUAL
Date: Sun, 04 Feb 2018 08:03:57 +0000
Message-ID: <34467.c362888604@nixpkgs.nixlore.dev>
In-Reply-To: <34467@nixpkgs.nixlore.dev>
References: <34467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34467#issuecomment-362888604
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So @magnetophon there are two problems:
1. Although `services.emacs.defaultEditor = true`, the variable `EDITOR` was still not set in a tty. To reproduce this, I could press Ctrl-Alt-F1 to go to text mode, log in as my user, then type `env | grep EDITOR`.
2. `VISUAL` is not set at all.

For 1, I can't reproduce this. Are you sure you have a clean zsh config?
For 2, we can of course set it with #34570. But as far as I can tell [[1]](https://unix.stackexchange.com/questions/4859/visual-vs-editor-whats-the-difference), [[2]](https://en.wikibooks.org/wiki/Guide_to_Unix/Environment_Variables#VISUAL), [[3]](https://wiki.archlinux.org/index.php/environment_variables), it doesn't matter. Do you have a particular program which is not working?
