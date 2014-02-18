From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Generate /etc/passwd and /etc/group statically
Date: Tue, 18 Feb 2014 17:12:46 +0000
Message-ID: <1076.c35407892@nixpkgs.nixlore.dev>
In-Reply-To: <1076@nixpkgs.nixlore.dev>
References: <1076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1076#issuecomment-35407892
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Personally, I like the fact that NixOS does _not_ assign a user id automatically. I manage several machines that ought to have an identical configuration. In particular, I want to be able to rsync the file system from one machine to another, etc. This kind of setup is far easier to manage if all machines have the same uids for all users. The current approach guarantees that this is the case, because no uid is ever assigned by the system. So I like that!

At the same time, I agree with Eelco that other people may not care to assign uids manually, and those people should be able to configure NixOS do to it for them.

As far as Hydra is concerned, my preferred solution would be to assign a hydra uid in NixOS. (That solution isn't perfectly modular, but I don't think that's important.)
