From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/systemd: install sysctl snippets
Date: Sun, 11 Aug 2019 15:18:48 +0000
Message-ID: <66482.c520236326@nixpkgs.nixlore.dev>
In-Reply-To: <66482@nixpkgs.nixlore.dev>
References: <66482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66482#issuecomment-520236326
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, then it is reasonable IMO.

On Sun, 11 Aug 2019, 17:13 Joachim F., <notifications@github.com> wrote:

> *@joachifm* commented on this pull request.
> ------------------------------
>
> In nixos/modules/profiles/hardened.nix
> <https://github.com/NixOS/nixpkgs/pull/66482#discussion_r312743279>:
>
> >    boot.kernel.sysctl."net.ipv4.conf.all.log_martians" = mkDefault true;
> -  boot.kernel.sysctl."net.ipv4.conf.all.rp_filter" = mkDefault true;
> +  boot.kernel.sysctl."net.ipv4.conf.all.rp_filter" = mkDefault "1";
>
> I wondered the same. I think the answer is
>
> In the case of rp_filter (which systemd would set to 2 (loose)), make
> our overrides to "1" more explicit.
>
> —
> You are receiving this because your review was requested.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/66482?email_source=notifications&email_token=AAE365D472OZPAH6FBVN223QEAUAVA5CNFSM4IK36MJ2YY3PNVWWK3TUL52HS4DFWFIHK3DMKJSXC5LFON2FEZLWNFSXPKTDN5WW2ZLOORPWSZGOCBGMVLQ#discussion_r312743279>,
> or mute the thread
> <https://github.com/notifications/unsubscribe-auth/AAE365ESEUYOM4EY67NES7TQEAUAVANCNFSM4IK36MJQ>
> .
>
