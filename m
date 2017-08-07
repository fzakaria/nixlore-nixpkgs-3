From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] trivial-builders: use shellcheck instead of 'sh -n'
Date: Mon, 07 Aug 2017 20:03:36 +0000
Message-ID: <28001.c320765559@nixpkgs.nixlore.dev>
In-Reply-To: <28001@nixpkgs.nixlore.dev>
References: <28001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28001#issuecomment-320765559
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree, the build tools should be kept minimal. Shellcheck looks great,
but it should be run at development time, not compile time. `sh -n` is
practically free.

On Mon, Aug 7, 2017, 8:44 PM Daiderd Jordan <notifications@github.com>
wrote:

> *@LnL7* commented on this pull request.
>
> I'm not sure if introducing the entire haskell build closure as a
> dependency for this is a good idea.
>
> —
> You are receiving this because you commented.
>
>
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/28001#pullrequestreview-54741094>,
> or mute the thread
> <https://github.com/notifications/unsubscribe-auth/AADWlpmFNSlzK2rvyr16FXbXTpS3uYrYks5sV1smgaJpZM4Ou6CN>
> .
>
