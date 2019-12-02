From: "c00w" <c00w@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGoModule: disable consult the checksum database on build
Date: Mon, 02 Dec 2019 20:45:45 +0000
Message-ID: <74811.c560573248@nixpkgs.nixlore.dev>
In-Reply-To: <74811@nixpkgs.nixlore.dev>
References: <74811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74811#issuecomment-560573248
X-GitHub-Login: c00w
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll take a deeper look later tonight, but the failure link seems to not
have the error message. I'm surprised that only this package would be
failing if all go modules were trying to do internet activity. Doesn't the
sandbox prevent that? I wonder if maybe this is the first package updated
since we stopped checking the sum files into the cache, triggering this
latent bug.

Edit: Github mobile is just bad - I see the failure message. LGTM
Edit2: I think the udp refusal is just the sandbox right?
On Sun, Dec 1, 2019, 20:58 Cole Mickens <notifications@github.com> wrote:

> It fails anyway since it tries to hit the network right? This issue
> blocked me here until I changed the version of Go used, based on another
> package using a similar workaround: #73613
> <https://github.com/NixOS/nixpkgs/pull/73613>
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/74811?email_source=notifications&email_token=AADWWN6WVCPAH2F54HBH4RDQWRTTZA5CNFSM4JTO25O2YY3PNVWWK3TUL52HS4DFVREXG43VMVBW63LNMVXHJKTDN5WW2ZLOORPWSZGOEFR6EDA#issuecomment-560194060>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AADWWN24EGSSRCW4XJDQOTLQWRTTZANCNFSM4JTO25OQ>
> .
>
