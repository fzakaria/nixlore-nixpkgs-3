From: "c00w" <c00w@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGoModule: disable default go module proxy
Date: Tue, 15 Oct 2019 21:04:28 +0000
Message-ID: <71049.c542404170@nixpkgs.nixlore.dev>
In-Reply-To: <71049@nixpkgs.nixlore.dev>
References: <71049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71049#issuecomment-542404170
X-GitHub-Login: c00w
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is perhaps a subtle bug here, since the modules are a fixed output
point, nix may reuse the cached module despite a change to how it is
generated, since the fixed output hash has not changed. If you rename the
derivation - it may show failures.

On Tue, Oct 15, 2019, 16:37 Wael Nasreddine <notifications@github.com>
wrote:

> The modSha256sum has not changed for gcsfuse, jx or pet. Are you sure
> this is needed?
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/71049?email_source=notifications&email_token=AADWWN53VBELYJN23HDFEGDQOYSXZA5CNFSM4JAD7HA2YY3PNVWWK3TUL52HS4DFVREXG43VMVBW63LNMVXHJKTDN5WW2ZLOORPWSZGOEBKELHQ#issuecomment-542393758>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AADWWN5EH572HZAPJQM7NO3QOYSXZANCNFSM4JAD7HAQ>
> .
>
