From: "I60R" <I60R@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] page: init at 2.3.4
Date: Sun, 22 Mar 2020 13:45:47 +0000
Message-ID: <82949.c602203228@nixpkgs.nixlore.dev>
In-Reply-To: <82949@nixpkgs.nixlore.dev>
References: <82949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82949#issuecomment-602203228
X-GitHub-Login: I60R
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This message appears when `$SHELL` is set to `/bin/bash` and then `:term tail -f <<EOF` is executed in neovim by page.

I'm able to reproduce it with `/bin/bash -c "tail -f <<EOF"`.

There's probably some bug on bash side and they should fix it. However, it shouldn't be blocker for us, since I simply need to find a way to create empty :term buffer even without spawning bash.
