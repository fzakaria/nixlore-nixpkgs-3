From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/mailman: postorius & hyperkitty support
Date: Wed, 11 Sep 2019 07:46:57 +0000
Message-ID: <67951.c530264045@nixpkgs.nixlore.dev>
In-Reply-To: <67951@nixpkgs.nixlore.dev>
References: <67951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67951#issuecomment-530264045
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is not a Python module that is usable otherwise. The files are specific
to mailman, and they're also situated in a folder that they are not
importable.

On Wed, Sep 11, 2019, 09:32 Peter Simons <notifications@github.com> wrote:

> *@peti* commented on this pull request.
> ------------------------------
>
> In pkgs/top-level/python-packages.nix
> <https://github.com/NixOS/nixpkgs/pull/67951#discussion_r323096318>:
>
> > @@ -715,6 +715,8 @@ in {
>
>    mailman = disabledIf (!isPy3k) (callPackage ../servers/mail/mailman/core.nix { });
>
> +  mailman-web = disabledIf (!isPy3k) (callPackage ../servers/mail/mailman/web.nix { });
>
> I don't know ... I am not convinced that defining that module exclusively
> for NixOS is an improvement.
>
> —
> You are receiving this because your review was requested.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/67951?email_source=notifications&email_token=AAQHZ3Z4JGV5KEILTQ3Z6M3QJCNJDA5CNFSM4IS6AZT2YY3PNVWWK3TUL52HS4DFWFIHK3DMKJSXC5LFON2FEZLWNFSXPKTDN5WW2ZLOORPWSZGOCEKTHZA#discussion_r323096318>,
> or mute the thread
> <https://github.com/notifications/unsubscribe-auth/AAQHZ35TBRCS6ESD7VUMGB3QJCNJDANCNFSM4IS6AZTQ>
> .
>
