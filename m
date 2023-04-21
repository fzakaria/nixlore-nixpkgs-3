From: "justinkb" <justinkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mount option x-systemd.makefs fails due to hardcoded path
Date: Fri, 21 Apr 2023 20:18:11 +0000
Message-ID: <41180.c1518294337@nixpkgs.nixlore.dev>
In-Reply-To: <41180@nixpkgs.nixlore.dev>
References: <41180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41180#issuecomment-1518294337
X-GitHub-Login: justinkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran into this for mkswap (from util-linux) when using systemd-cryptsetup
(you should be able to reproduce it with a crypttab entry that specifies a
swap entry), so something like this issue is definitely still relevant. Not
sure why the find_executable invocation for mkswap can't find the one from
util-linux, but it can't.

On Fri, Apr 21, 2023, 7:31 PM Florian Klink ***@***.***>
wrote:

> Closed #41180 <https://github.com/NixOS/nixpkgs/issues/41180> as
> completed.
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/41180#event-9069747955>, or
> unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AABVHKCTGYTAGGFYU54SXCTXCK77BANCNFSM4FCBNW6A>
> .
> You are receiving this because you commented.Message ID:
> ***@***.***>
>
