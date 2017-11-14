From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pam_ssh_agent_auth allowing users to define own ssh pubkey
Date: Tue, 14 Nov 2017 18:41:56 +0000
Message-ID: <31611.c344356386@nixpkgs.nixlore.dev>
In-Reply-To: <31611@nixpkgs.nixlore.dev>
References: <31611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31611#issuecomment-344356386
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, it looks like we can keep most backwards-compatibility by changing ~
to /home/%U, but that won't catch non-default homedirs.

However, personally I would love to only allow ssh keys from /etc. That's
what I was assuming when I enabled it…

On Tue, Nov 14, 2017 at 11:28 AM Franz Pletz <notifications@github.com>
wrote:

> The authorized_keys paths should probably be configurable anyway but the
> default is pretty bad. I think we should just remove the ~ paths. This
> breaks backward-compatibility but I'm not sure how to disable
> allow_user_owned_authorized_keys_file after reading the man page.
>
> This is also probably worth a CVE. Opinions? /cc @grahamc
> <https://github.com/grahamc>
>
> —
> You are receiving this because you authored the thread.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/31611#issuecomment-344214222>,
> or mute the thread
> <https://github.com/notifications/unsubscribe-auth/AADWlvA8VOt87TWF5BsLsysqxZZXa4GRks5s2WthgaJpZM4Qb_hN>
> .
>
