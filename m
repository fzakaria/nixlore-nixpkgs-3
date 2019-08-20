From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] khal: build and install man page
Date: Tue, 20 Aug 2019 05:39:03 +0000
Message-ID: <66962.c522861371@nixpkgs.nixlore.dev>
In-Reply-To: <66962@nixpkgs.nixlore.dev>
References: <66962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66962#issuecomment-522861371
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Mon, 19 Aug 2019 22:07:52 -0700, Matthieu Coudron <notifications@github.com> wrote:
> While at it maybe you could install https://github.com/pimutils/khal/blob/master/misc/khal.desktop else I will do it in a follow up PR

I started, the following addition to postInstall should do the trick:
```
    # desktop
    install -Dm755 misc/khal.desktop -t $out/share/applications
```
This doesn't work as-is however, since the current khal release doesn't
have the `.desktop` file.
Looks like someone we know was behind the PR adding it! ;)

Accordingly I may let you tackle this.  I'll give it a go..

Maybe just fetchpatch the commit (in addition to snippet above),
drop the patch when bumping khal?

>
> --
> You are receiving this because you authored the thread.
> Reply to this email directly or view it on GitHub:
> https://github.com/NixOS/nixpkgs/pull/66962#issuecomment-522855013Non-text part: text/html
