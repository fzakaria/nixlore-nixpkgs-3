From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix letsencrypt
Date: Sun, 30 Jun 2019 13:53:15 +0000
Message-ID: <60219.c507038193@nixpkgs.nixlore.dev>
In-Reply-To: <60219@nixpkgs.nixlore.dev>
References: <60219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60219#issuecomment-507038193
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

RemainAfterExit will work but then the unit remains active which means the
timer unit will not periodically activate it causing your certs to expire :p

On Sun, Jun 30, 2019, 15:37 Graham Christensen <notifications@github.com>
wrote:

> Even with remain after exit?
>
> On Sun, Jun 30, 2019, at 9:28 AM, Arian van Putten wrote:
> > One big problem:
>
> > You can't `waitForUnit` on `oneshot` services, as their state goes from
> `inactive => activating => inactive`. This makes the tests currently fail.
>
> > If anybody has an idea on how to test for oneshots firing, please let me
> know
>
> > —
> > You are receiving this because you commented.
> > Reply to this email directly, view it on GitHub <
> https://github.com/NixOS/nixpkgs/pull/60219?email_source=notifications&email_token=AAASXLGF3OCJIHVAAU76XCTP5CYGLA5CNFSM4HIOERIKYY3PNVWWK3TUL52HS4DFVREXG43VMVBW63LNMVXHJKTDN5WW2ZLOORPWSZGODY4MGII#issuecomment-507036449>,
> or mute the thread <
> https://github.com/notifications/unsubscribe-auth/AAASXLDKA3PTU4J5O4WJLO3P5CYGLANCNFSM4HIOERIA
> >.
>
> —
> You are receiving this because you authored the thread.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/60219?email_source=notifications&email_token=AAEZNI6PE2RMN22SUGLFHPDP5CZIXA5CNFSM4HIOERIKYY3PNVWWK3TUL52HS4DFVREXG43VMVBW63LNMVXHJKTDN5WW2ZLOORPWSZGODY4MK3I#issuecomment-507037037>,
> or mute the thread
> <https://github.com/notifications/unsubscribe-auth/AAEZNI4YSU7EOVB64Q2VNWTP5CZIXANCNFSM4HIOERIA>
> .
>
