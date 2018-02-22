From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pam_ssh_agent_auth allowing users to define own ssh pubkey
Date: Thu, 22 Feb 2018 07:43:14 +0000
Message-ID: <31611.c367593680@nixpkgs.nixlore.dev>
In-Reply-To: <31611@nixpkgs.nixlore.dev>
References: <31611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31611#issuecomment-367593680
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok so the difference is that for me, strictly the specified key should be
allowed to sudo, and for you, any key that ssh accepts is ok. It should
definitely be configurable then, but I still think the default should be
strict.

On Thu, Feb 22, 2018, 8:32 AM sometimes-i-send-pull-requests, <
notifications@github.com> wrote:

> I maintain a multi-user installation of NixOS where I initially create
> users with one public key they provide me, and thereafter they are free to
> add their own keys. In my installation, it is intentional that users are
> able to add their own keys, and sudo needs to follow along. So, if this
> behavior is changed, it is important to me that there's a way to change it
> back to the way it is currently, as in my installation, this is intended
> behavior. (I even submitted PR #23435
> <https://github.com/NixOS/nixpkgs/pull/23435> to fix this behavior when
> it broke once.)
>
> Aside from my own use case, I also have qualms about making this change
> default in general. The root of my objection stems from the inconsistency
> it would introduce with how OpenSSH handles keys. As a user, I expect that
> if I turn on PAM SSH authentication, then it will use the same set of keys
> that OpenSSH uses for authentication. If we now say that configured keys
> are inherently more trustworthy than user-specified keys (which is
> reasonable), but apply that only to sudo and not also login to the system
> in general, that is inconsistent and *looks* like a bug (even if it is
> not really a bug, and was an intentional design decision because of this
> issue).
>
> I agree that this ought to be configurable because I can certainly see
> some administrators wanting the ability to turn this off. It should also be
> configurable independently of how OpenSSH chooses which keys to use. It can
> even default to allowing only configured keys rather than user-provided
> keys, as long as OpenSSH uses the same default. But, I do think those two
> defaults need to match, because anything else looks strange and
> inconsistent.
>
> —
> You are receiving this because you authored the thread.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/31611#issuecomment-367591667>,
> or mute the thread
> <https://github.com/notifications/unsubscribe-auth/AADWll6vMGt3kjzORGx9aFLRAPrnX104ks5tXRf6gaJpZM4Qb_hN>
> .
>
