From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] salt: 2019.2.0 -> 3000.2
Date: Sun, 03 May 2020 16:30:44 +0000
Message-ID: <85561.c623137123@nixpkgs.nixlore.dev>
In-Reply-To: <85561@nixpkgs.nixlore.dev>
References: <85561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85561#issuecomment-623137123
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since this is a standalone application, you can override the pyyaml version
to 5.X and build with that. I'm not able to post an example right now, but
a search for overridepythonattrs should show an example.

On Sun, May 3, 2020, 9:31 AM Martin Weinelt <notifications@github.com>
wrote:

> Does anyone know if the salt-minion in 20.03 and 19.09 actually works?
>
> Yep, is outdated and seems to work.
>
> ❯ git reset --hard release-20.03
>
> HEAD is now at c0137ebba71 Merge pull request #86604 from LibreCybernetics/backport-keybase-upgrades
>
> ❯ nix-build -A salt
>
> these paths will be fetched (9.22 MiB download, 47.56 MiB unpacked):
>
>   /nix/store/02ra46sj0kh4alkz76cd3vnfmcdprd5b-salt-2019.2.0
>
> copying path '/nix/store/02ra46sj0kh4alkz76cd3vnfmcdprd5b-salt-2019.2.0' from 'https://cache.nixos.org'...
>
> /nix/store/02ra46sj0kh4alkz76cd3vnfmcdprd5b-salt-2019.2.0
>
> ❯ cd result/bin
>
> ❯ ls
>
> salt  salt-api  salt-call  salt-cloud  salt-cp  salt-key  salt-master  salt-minion  salt-proxy  salt-run  salt-ssh  salt-syndic  salt-unity  spm
>
> ❯ ./salt-minion --version
>
> /nix/store/02ra46sj0kh4alkz76cd3vnfmcdprd5b-salt-2019.2.0/lib/python2.7/site-packages/salt/scripts.py:198: DeprecationWarning: Python 2.7 will reach the end of its life on January 1st, 2020. Please upgrade your Python as Python 2.7 won't be maintained after that date.  Salt will drop support for Python 2.7 in the Sodium release or later.
>
> salt-minion 2019.2.0 (Fluorine)
>
>
> For some reason v2019.2.4 requires an older PyYAML version, ours is at 5.2
> already, but I can't see that requirement in their repository.
>
> —
> You are receiving this because you commented.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/85561#issuecomment-623110795>, or
> unsubscribe
> <https://github.com/notifications/unsubscribe-auth/ACNZYI4FXO6SWNFYE2BVBMLRPVW3FANCNFSM4MLZJ46A>
> .
>
