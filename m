From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/xsession: use graphical systemd user target
Date: Thu, 25 May 2017 20:40:48 +0000
Message-ID: <26094.c304118159@nixpkgs.nixlore.dev>
In-Reply-To: <26094@nixpkgs.nixlore.dev>
References: <26094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26094#issuecomment-304118159
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, and there is also documentation about `graphical-session.target` in the manpage `systemd.special(7)`. 

Pondering about it some more, I think we should indeed override `graphical-session.target` instead of defining a new target because the semantic differences are in fact not very serious. The main difference is how the target can be activated but services would be activated the same way. I'll update the code.
