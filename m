From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hash mismatch when deriving Pango
Date: Fri, 06 Sep 2019 04:17:47 +0000
Message-ID: <67537.c528701043@nixpkgs.nixlore.dev>
In-Reply-To: <67537@nixpkgs.nixlore.dev>
References: <67537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67537#issuecomment-528701043
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW, the reason the hash changed is because `gitlab` includes the server's version of `git` in the patch comment, and they upgraded from `git-2.18.1` to `git-2.22`.

`fetchpatch` correctly strips this comment and avoids the issue; thanks for the fix!
