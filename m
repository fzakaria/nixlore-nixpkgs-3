From: "Baughn" <Baughn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Set MAIL to mailspool
Date: Thu, 26 Feb 2015 16:52:39 +0000
Message-ID: <6571.c76215783@nixpkgs.nixlore.dev>
In-Reply-To: <6571@nixpkgs.nixlore.dev>
References: <6571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6571#issuecomment-76215783
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The MAIL environment variable is used by a number of MUAs, such as mutt, to find the location of incoming email. It defaults to /var/mail (by glibc fiat; it isn't allowed to be unset), but it needs to be configured depending on where the MDA you've installed stores its email.

This postfix package is hardcoded to use /var/spool/mail, so I'm setting the MAIL variable correspondingly. Really, it should be set individually for all MDAs available in nixos, but I don't know where to find a complete list.
