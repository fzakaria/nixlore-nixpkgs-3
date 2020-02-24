From: "leo60228" <leo60228@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xpra: 2.5.3 -> 3.0.5
Date: Mon, 24 Feb 2020 13:41:28 +0000
Message-ID: <78735.c590324906@nixpkgs.nixlore.dev>
In-Reply-To: <78735@nixpkgs.nixlore.dev>
References: <78735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78735#issuecomment-590324906
X-GitHub-Login: leo60228
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just got a chance to test this, but it seems like (likely due to unrelated changes?) both this and a self-built Xpra hang immediately after opening a socket. `strace` shows that the hang is on a `poll`. I have to `pkill -9` or `^\`, not just `^C`.
