From: "woehr" <woehr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add crosstool-ng package
Date: Tue, 31 Mar 2015 02:09:46 +0000
Message-ID: <6952.c87899808@nixpkgs.nixlore.dev>
In-Reply-To: <6952@nixpkgs.nixlore.dev>
References: <6952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6952#issuecomment-87899808
X-GitHub-Login: woehr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I grep'ed -ltermcap and it isn't being used in the configure script that is failing. I'm fairly certain now that this actually an issue with finding ncurses. A simple gdb derivation with ncurses in its buildInputs avoids the error, so it seems just adding ncurses to PATH is insufficient. I'm trying to figure out what being in buildInputs does differently than just being added to PATH. Any ideas? (PS, thanks for all the help so far @bjornfor).
