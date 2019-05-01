From: "callahad" <callahad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitAndTools.gitFastExport: (old) -> v190107
Date: Wed, 01 May 2019 17:21:46 +0000
Message-ID: <60653.c488348561@nixpkgs.nixlore.dev>
In-Reply-To: <60653@nixpkgs.nixlore.dev>
References: <60653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60653#issuecomment-488348561
X-GitHub-Login: callahad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, cool, didn't know of those attributes. Will amend the pull request when
I'm back at my computer.

On Wed, May 1, 2019, 17:57 symphorien <notifications@github.com> wrote:

> *@symphorien* commented on this pull request.
> ------------------------------
>
> In
> pkgs/applications/version-management/git-and-tools/fast-export/default.nix
> <https://github.com/NixOS/nixpkgs/pull/60653#discussion_r280136363>:
>
> >    installPhase = ''
>
> -    sed -i "s@/usr/bin/env.*@$(type -p python)@" *.py
>
> -    l=$out/libexec/git-fast-export
>
> -    mkdir -p $out/{bin,doc/git-fast-export} $l
>
> -    sed -i "s@ROOT=.*@ROOT=$l@" *.sh
>
> -    mv *.sh $out/bin
>
> -    mv *.py $l
>
> -    for p in $out/bin/*.sh; do
>
> -      wrapProgram $p \
>
> -        --prefix PYTHONPATH : "$(echo ${mercurial}/lib/python*/site-packages):$(echo ${mercurial.python}/lib/python*/site-packages)${stdenv.lib.concatMapStrings (x: ":$(echo ${x}/lib/python*/site-packages)") mercurial.pythonPackages or []}" \
>
> -        --prefix PATH : "$(dirname $(type -p python))":$l
>
> +    binPath=$out/bin
>
> +    libexecPath=$out/libexec/${pname}
>
> +    sitepackagesPath=$out/lib/python2.7/site-packages
>
>
> ⬇️ Suggested change
>
> -    sitepackagesPath=$out/lib/python2.7/site-packages
>
> +    sitepackagesPath=$out/${mercurial.python.sitePackages}
>
>
> —
> You are receiving this because you authored the thread.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/60653#pullrequestreview-232654664>,
> or mute the thread
> <https://github.com/notifications/unsubscribe-auth/AAAF5APIMGHGPUYKDDRTUUTPTHDXLANCNFSM4HJUYKFQ>
> .
>
