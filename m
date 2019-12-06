From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] Fix/clean up various ibus-engines
Date: Fri, 06 Dec 2019 23:57:56 +0000
Message-ID: <71442.c562786828@nixpkgs.nixlore.dev>
In-Reply-To: <71442@nixpkgs.nixlore.dev>
References: <71442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71442#issuecomment-562786828
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>     * ibus-engines.libpinyin: 1.10.0 -> 1.11.1
>       Commit message needs indent fix.

The nested list is intentional as it highlights important changes in each release. There are not many, though.

>     * ibus-engines.anthy: clean up
>       I believe we should be using fetchFromGitHub for the fetch.

I keep confusing it too but `archive` is the VCS tarball, `releases/download` are the uploaded artefacts.

>       The commit msg has `* 1.5.11 switched from intltool to anthy`. probably meant gettext?

Oops, fixed.
 
>     * ibus-engines.uniemoji: modernize
>       Let's use placeholder

:+1:
 
>     * nixos/ibus: install D-Bus services
>       Not sure if I'm remembering this correctly, but could we get issues with multiple uses of
>       `programs.dconf.enable` in our modules?

It should not matter unless someone sets it to something different than `true`. But then it would fail at runtime, so the conflict would be fine.
