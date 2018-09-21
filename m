From: "Avaq" <Avaq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] twa: init at 1.3.1
Date: Fri, 21 Sep 2018 12:16:28 +0000
Message-ID: <47112.c423511677@nixpkgs.nixlore.dev>
In-Reply-To: <47112@nixpkgs.nixlore.dev>
References: <47112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47112#issuecomment-423511677
X-GitHub-Login: Avaq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> needs to be wrapped with makeWrapper to have curl, netcat and ncurses in its PATH -- @Mic92 

Done. This time I tested with `nix-shell --pure` and found it working.

However, I also realized that the `tscore` command being installed runs with `awk` as the interpreter. Is it normal that this (and bash for `twa`) are kind of implicit run-time dependencies?
