From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: boost headers: not recognized as "system"
Date: Fri, 21 Oct 2016 15:56:01 +0000
Message-ID: <15931.c255415482@nixpkgs.nixlore.dev>
In-Reply-To: <15931@nixpkgs.nixlore.dev>
References: <15931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15931#issuecomment-255415482
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, IIRC there was some dependency from within KDE packages, for example. Being header-only is neither required and nor enough to trigger this dependency. It's about the way `__FILE__` is used in the header.

We could patch the `__FILE__` occurrences, for example, but I see no easy solution ATM (the current `sed` there is simple).
