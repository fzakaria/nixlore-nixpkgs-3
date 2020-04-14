From: "immae" <immae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/httpd: modernize module standards
Date: Tue, 14 Apr 2020 08:41:59 +0000
Message-ID: <85043.c613307311@nixpkgs.nixlore.dev>
In-Reply-To: <85043@nixpkgs.nixlore.dev>
References: <85043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85043#issuecomment-613307311
X-GitHub-Login: immae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the work @aanderse!

Did you test your PR on your servers? I don’t see anything wrong here, but didn’t test it yet.

What comes from the top of my head:
- privileged ports, but it is handled by the capability (I didn’t know it was possible !)
- All my certificates are owned by root, so apache won’t be able to read anything. This is similar to nginx so I guess it is a good thing to push for anyway.
- CGI’s are not limited to perl/php and may break as sometimes they run as other users, but I don’t have any such to test. I suppose the sane recommendations is now to have independent workers running and use sockets to talk with them, which is already handled.

I agree that any "sandboxing" option from systemd could have big consequences as far as httpd is concerned, since it needs access to directories which don’t belong to him or are at many places in the system. That would force to have a big systemd configuration to list them all (not infeasible though).
