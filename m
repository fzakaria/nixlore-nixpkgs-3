From: "rzetterberg" <rzetterberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Godot: Packaging a Godot binary and running it only displays a gray window.
Date: Tue, 10 Jan 2017 21:12:47 +0000
Message-ID: <21743.c271699505@nixpkgs.nixlore.dev>
In-Reply-To: <21743@nixpkgs.nixlore.dev>
References: <21743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21743#issuecomment-271699505
X-GitHub-Login: rzetterberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I encounter the exact same thing on my machine that is running NixOS unstable.

However, If I install Godot 2.1.1 stable inside Steam and perform the same steps inside the Steam installed Godot, then the **executable works**:

![tetris-steam](https://cloud.githubusercontent.com/assets/766350/21824482/e89bbf5e-d77f-11e6-83c9-454d4117c0fd.png)

Looking at the output of `ldd` they both use the same linked libraries:

- [ldd output for tetris](https://ufile.io/83b2f)
- [ldd output for tetris-steam](https://ufile.io/683911)

Looking at steam, it seems like @abbradar has most commits in nixpkgs. Any hints on what could be different using a program inside steam?
