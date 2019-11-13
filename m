From: "coreyoconnor" <coreyoconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python.pkgs.tensorflow: 1.14.0 -> 1.15.0
Date: Wed, 13 Nov 2019 17:23:58 +0000
Message-ID: <71282.c553504502@nixpkgs.nixlore.dev>
In-Reply-To: <71282@nixpkgs.nixlore.dev>
References: <71282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71282#issuecomment-553504502
X-GitHub-Login: coreyoconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Correct: the work around is not needed for newer cuda. The workaround
actually instructs nix to copy that specific path to the store. Which does
not exist on newer cuda toolkit. Thus it will fail due to not finding the
path.

(On mobile)

On Wed, Nov 13, 2019, 12:41 AM Timo Kaufmann <notifications@github.com>
wrote:

> Thanks for testing! I don't quite understand what you're saying though. So
> the workaround is not necessary for a newer cudatoolkit? That's good, but
> why does it fail? If the workaround is not necessary, it still shouldn't do
> any harm right?
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/71282?email_source=notifications&email_token=AAAIMDPASHOEV2BJNL4YQJ3QTO4TDA5CNFSM4JBYKW7KYY3PNVWWK3TUL52HS4DFVREXG43VMVBW63LNMVXHJKTDN5WW2ZLOORPWSZGOED5KQTQ#issuecomment-553297998>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAAIMDICQVDEYWLWQ2FTU3LQTO4TDANCNFSM4JBYKW7A>
> .
>
