From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.03] firefox: Add patch to fix AES GCM IV bit size
Date: Thu, 14 May 2020 00:15:13 +0000
Message-ID: <87773.c628311908@nixpkgs.nixlore.dev>
In-Reply-To: <87773@nixpkgs.nixlore.dev>
References: <87773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87773#issuecomment-628311908
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We got extra NSS attributes on the stable branches for Firefox. Mozilla is
very picky about the versions of their deps and thus we have to provide
newer NSS, rustc, sqlite,.. occasionally for newer versions of Firefox.

On Thu, May 14, 2020, 1:35 AM Emily <notifications@github.com> wrote:

> This patch is only relevant when using NSS 3.52; 20.03 uses 3.49.2
> <https://github.com/NixOS/nixpkgs/blob/release-20.03/pkgs/development/libraries/nss/default.nix>
> and 19.09 uses 3.46.1
> <https://github.com/NixOS/nixpkgs/blob/release-19.09/pkgs/development/libraries/nss/default.nix>,
> so I don't think it should need backporting unless the plan is to bump the
> NSS versions on those releases too?
>
> —
> You are receiving this because you authored the thread.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/87773#issuecomment-628300051>, or
> unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AAE365AV24MSHEBQMWGMFB3RRMVD7ANCNFSM4NAF4KOQ>
> .
>
