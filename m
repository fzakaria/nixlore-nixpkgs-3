From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: provide nss modules globally instead of hacking them with nscd
Date: Thu, 07 May 2020 08:48:35 +0000
Message-ID: <55276.c625119902@nixpkgs.nixlore.dev>
In-Reply-To: <55276@nixpkgs.nixlore.dev>
References: <55276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55276#issuecomment-625119902
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the meantime, I could spot the "resolve-via-nscd" timeouts - see https://gitlab.com/freedesktop-sdk/mirrors/sourceware/glibc/-/blob/master/nscd/nscd_helper.c#L216. (5secs)

If these timeout, glibc gives up waiting for nscd and tries to resolve locally (without having nss modules available, so it'll likely fail as well).

5 seconds is at least more time than Microsoft is willing to wait for slow lookups like LLMNR (https://docs.microsoft.com/en-us/previous-versions/windows/it-pro/windows-server-2012-r2-and-2012/dn305896(v=ws.11) - so it should be enough for us as well.

What do others think?
