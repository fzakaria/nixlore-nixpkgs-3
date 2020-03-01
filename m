From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos-containers: fix atomic restart
Date: Sun, 01 Mar 2020 19:43:40 +0000
Message-ID: <80169.c593136816@nixpkgs.nixlore.dev>
In-Reply-To: <80169@nixpkgs.nixlore.dev>
References: <80169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80169#issuecomment-593136816
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My 'fix' didn't really help unfortunately.  I hit  what I think is a bug in
systemd https://github.com/systemd/systemd/issues/14961

(The fix was setting KillSignal=SIGRTMIN+3 with KeepUnit, such that
systemd-nspawn gracefully kills the underlying container on SIGTERM. This is the default for systemd-nspawn in --boot mode, but because we can't use boot mode in NixOS because the systemd binary in the container isn't in the expected place, you have to pass an additional --kill-signal).

Maybe it's something obvious that I'm doing wrong. I'll give it one more look Tuesday during Berlin NixOS meetup

On Sun, Mar 1, 2020, 19:24 Danylo Hlynskyi <notifications@github.com> wrote:

> @arianvp <https://github.com/arianvp> kind ping :)
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/80169?email_source=notifications&email_token=AAEZNI43WFCPY22HCPMCFL3RFKR4DA5CNFSM4KVWU6W2YY3PNVWWK3TUL52HS4DFVREXG43VMVBW63LNMVXHJKTDN5WW2ZLOORPWSZGOENNGVNY#issuecomment-593128119>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAEZNIYHWP5UM3WDTRGKOUDRFKR4DANCNFSM4KVWU6WQ>
> .
>
