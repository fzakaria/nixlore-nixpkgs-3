From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notmuch: build with gmime2 for now
Date: Thu, 19 Apr 2018 13:43:57 +0000
Message-ID: <39146.c382740954@nixpkgs.nixlore.dev>
In-Reply-To: <39146@nixpkgs.nixlore.dev>
References: <39146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39146#issuecomment-382740954
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, you could use that as well to test whether `notmuch show --decrypt` works as well.

If I understand [`id:87fu9nc59a.fsf@tethera.net`](https://notmuchmail.org/pipermail/notmuch/2017/025768.html) correctly, the SIGSEGV shouldn't happen with the current notmuch release and gmime 2:
> This is fixed by either using gmime 3.0, notmuch 0.25.2, or notmuch master.

I followed the mailthread [`874lsn6c1h.fsf@oxij.org`](https://notmuchmail.org/pipermail/notmuch/2017/025211.html), seems like you already had similar problems some time ago :-)
Back then, adding `gpgme` fixed it.

It looks like recent gmime-3 doesn't call the `gpg` binary directly anymore (only in its testsuite), and uses `gpgme` exclusively, so not sure what's breaking here.
