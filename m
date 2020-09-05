From: "khumba" <khumba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Relax code style checks in python testing driver's testScripts's
Date: Sat, 05 Sep 2020 16:42:55 +0000
Message-ID: <72964.c687634086@nixpkgs.nixlore.dev>
In-Reply-To: <72964@nixpkgs.nixlore.dev>
References: <72964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72964#issuecomment-687634086
X-GitHub-Login: khumba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd missed aszlig's mention that of "fmt: off" earlier, and for my main use case, tests outside of Nixpkgs, that is enough (and yes let's document that).  It's funny though, it doesn't seem to disable it completely, Black still complains on extra newlines at EOF, which you get if you use

    ''
      # fmt: off
      ${testScript}
    ''

to disable it en masse.

For tests in Nixpkgs, if we keep Black then I'm fine if we just want to relax certain rules.  One other rule I thought was unnecessary in some tests I wrote (non-Nixpkgs) was wanting to break the start of a multiline function call "log.log(machine.success(<nl>" into two lines with extra indentation just for that part.  Feel free to disagree there though, I don't know PEP-8 very well.

On September 5, 2020 7:00:41 a.m. PDT, Florian Klink <notifications@github.com> wrote:
>It seems https://github.com/NixOS/nixpkgs/pull/96515 from @khumba was
>closed due to black supporting `# fmt: off`.
>
>@Ma27 I assume best plan forward would be proposing a PR switching from
>black to another linter, configured as described above.
>
>--
>You are receiving this because you were mentioned.
>Reply to this email directly or view it on GitHub:
>https://github.com/NixOS/nixpkgs/issues/72964#issuecomment-687615419
