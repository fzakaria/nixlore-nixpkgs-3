From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: notmuch: build broken with gnupg 2.2.6 (18.03)
Date: Thu, 19 Apr 2018 09:31:04 +0000
Message-ID: <39124.c382671838@nixpkgs.nixlore.dev>
In-Reply-To: <39124@nixpkgs.nixlore.dev>
References: <39124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39124#issuecomment-382671838
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems notmuch isn't able to get the `sigstatus` from `GMime`.

I did not yet look on whether this is related to the changes documented in https://github.com/jstedfast/gmime/commit/80e7e96e26c1f0fe44b9a0237210f4d1298817c5.

https://github.com/flokli/notmuch/commit/f7dc4cf8958702d338763364281802e9487f2eaf would mark those tests as broken, but this doesn't really help if `sigstatus` handling in notmuch is broken…
