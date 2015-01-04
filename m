From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cups does not detect my wireless printer
Date: Sun, 04 Jan 2015 17:37:55 +0000
Message-ID: <5409.c68641266@nixpkgs.nixlore.dev>
In-Reply-To: <5409@nixpkgs.nixlore.dev>
References: <5409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5409#issuecomment-68641266
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, now CUPS supports only one printer discovery mechanism: DNSSD. And note that it does only publishing. So the first implication is that you’ll need Avahi or something like this both on the server and on the client.

Most likely your printer sends DNSSD announcements, you can check this by running `avahi-browse -t _ipp._tcp` (or maybe `avahi-browse -t _printer._tcp`).

Also CUPS doesn’t perform any kind of remote printer discovery now, you’ll have to run `cups-browsed` for this. And, yes, as far as I can see it is not implemented in NixOS yet. Honestly, there were some problems with CUPS maintainership here (#1120, #2906)  and I’m not even sure they are completely solved. But this doesn’t mean you can’t quickly add a NixOS module for `cups-browsed`.
