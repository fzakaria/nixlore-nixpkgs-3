From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fsck is not run automatically for non-root filesystems
Date: Wed, 22 Aug 2018 00:53:38 +0000
Message-ID: <29139.c414869814@nixpkgs.nixlore.dev>
In-Reply-To: <29139@nixpkgs.nixlore.dev>
References: <29139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29139#issuecomment-414869814
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

well, the rebuild finally finished.  It did in fact create the `Requires` and `After` lines in `/run/systemd/generated/*.mount`, and the fscks actually ran.

But, I'm going to explore the option of augmenting `systemd`'s path -- that seems like a cleaner fix.
