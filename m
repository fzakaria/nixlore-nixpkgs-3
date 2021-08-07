From: "mrkkrp" <mrkkrp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 18.03: ntpd fails to shutdown properly
Date: Sat, 07 Aug 2021 20:59:17 +0000
Message-ID: <38627.c894706237@nixpkgs.nixlore.dev>
In-Reply-To: <38627@nixpkgs.nixlore.dev>
References: <38627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38627#issuecomment-894706237
X-GitHub-Login: mrkkrp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ended up by switching to `chrony`. `ntpd` proved to be very unfriendly: it keeps saying `Clock Unsynchronized` but when I added an option to make the log more verbose (hoping to understand also what exactly happens during shut downs) it started to hang on startup so that systemd had to shut it down after a timeout. In addition to that if an `ntpd` process is started on its own it is very difficult to kill... No problems with `chrony`.
