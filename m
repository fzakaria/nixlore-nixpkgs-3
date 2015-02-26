From: "Baughn" <Baughn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Set MAIL to mailspool
Date: Thu, 26 Feb 2015 17:27:44 +0000
Message-ID: <6571.c76223372@nixpkgs.nixlore.dev>
In-Reply-To: <6571@nixpkgs.nixlore.dev>
References: <6571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6571#issuecomment-76223372
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well--I'm not quite sure about the distinction, but I'm using it as a server install.

What the previous MAIL behaviour breaks is... all user (command-line) processing of email. It doesn't prevent email from being sent outside of the system, and it doesn't technically stop postfix from working, but all delivery to local users will in effect silently drop mail on the floor, since nothing will know where to find it.

Admittedly I'm not a mail-server expert, and you're welcome to seek a second opinion, but it seems to me that we'd be exchanging known-broken behaviour for possibly-broken behaviour that at least works in the common case. The kind of users who might run into further problems are also more likely able to debug them.
