From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] [RFC] nixpkgs/tests: create nixos-independent PoC tests
Date: Fri, 16 Mar 2018 13:12:47 +0000
Message-ID: <36842.c373708931@nixpkgs.nixlore.dev>
In-Reply-To: <36842@nixpkgs.nixlore.dev>
References: <36842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36842#issuecomment-373708931
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:-1:  on this, for several reasons:

* Duplicating the VM testing infrastructure in a crappy language (bash) that's significantly worse to maintain or write correct code in than Perl doesn't seem like a good idea to me. For example, I see functions for starting X, waiting for windows to appear, starting services, doing OCR, etc., all things already provided by our VM testing infrastructure and done in a pretty ad hoc way. E.g. doing `ighttpd -f lighttpd.conf &` and then waiting in an infinite loop for the server to become ready is worse than `systemctl start ighttpd`.

* Package tests should be kept close to the Nix expression for the package. I would expect the coreutils tests to live in pkgs/tools/misc/coreutils.
