From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sublime3: fix gksu support
Date: Mon, 17 Jun 2019 10:28:37 +0000
Message-ID: <63236.c502627243@nixpkgs.nixlore.dev>
In-Reply-To: <63236@nixpkgs.nixlore.dev>
References: <63236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63236#issuecomment-502627243
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can confirm that the libredirect patch alone is sufficient to fix pkexec calls.

As I have a rather minimalistic desktop environment: is there any extra config needed to get `pkexec` running properly (`/run/wrappers/bin/pkexec` exists and works)?

When I try to save I get `/usr/bin/pkexec failed`(according to strace `/run/wrappers/bin/pkexec` is used, but `$0` in the `execve` call is `/usr/bin/pkexec`, so it seems to be a `pkexec` problem on my machine).
