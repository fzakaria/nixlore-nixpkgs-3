From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Link to libraries through absolute paths?
Date: Mon, 06 May 2019 21:50:20 +0000
Message-ID: <24844.c489796377@nixpkgs.nixlore.dev>
In-Reply-To: <24844@nixpkgs.nixlore.dev>
References: <24844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24844#issuecomment-489796377
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Mon, 06 May 2019 14:07:09 -0700, Ambroz Bizjak <notifications@github.com> wrote:
> If we do this then we could also try disabling the directory-existence check and caching. Because once we're not checking machine directories, almost all candidate library directories do exist (because of `RUNPATH` stripping for example), so doing the stat calls and maintaining the cache is probably costlier than just checking for the library in all candidate directories.

:+1: and especially for dropping the arch bits. We can use an env var to
help with any compat issues, if things progress to that point.

For some of these searches, it almost seems possible we could bind-mount
the paths together (directory "union"? :D) -- but that might be slow
or problematic.

Anyway thanks for pushing this, please share any/all findings/results!

<3

>
> --
> You are receiving this because you are subscribed to this thread.
> Reply to this email directly or view it on GitHub:
> https://github.com/NixOS/nixpkgs/issues/24844#issuecomment-489776899Non-text part: text/html
