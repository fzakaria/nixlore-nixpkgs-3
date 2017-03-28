From: "Baughn" <Baughn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xfce: add screenLock option
Date: Tue, 28 Mar 2017 18:48:45 +0000
Message-ID: <23492.c289867614@nixpkgs.nixlore.dev>
In-Reply-To: <23492@nixpkgs.nixlore.dev>
References: <23492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23492#issuecomment-289867614
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some stracing found the problem: For *whatever* reason, with xlockmore installed in my user profile, it's calling unix_chkpwd for root instead of, well, me.

I'm really quite terribly confused now.
