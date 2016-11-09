From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd syslog-ng service fails to activate
Date: Wed, 09 Nov 2016 23:53:48 +0000
Message-ID: <20153.c259561232@nixpkgs.nixlore.dev>
In-Reply-To: <20153@nixpkgs.nixlore.dev>
References: <20153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20153#issuecomment-259561232
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> how could this work ?

`wantedBy` means that the syslog-ng unit will be activated (started) if `multi-user.target` gets activated. By itself this relation defines no order. That's why you can add `after` and `before` relations as you wish.

As I've mention in #20211, the root problem is that our current version of syslog-ng can't be built with our current version of systemd and thus the sd-notify feature is not present.
