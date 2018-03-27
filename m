From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Always cross compile
Date: Tue, 27 Mar 2018 12:24:19 +0000
Message-ID: <21471.c376505331@nixpkgs.nixlore.dev>
In-Reply-To: <21471@nixpkgs.nixlore.dev>
References: <21471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21471#issuecomment-376505331
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, maybe we can achieve that with a CAS store, but only if the bytecode
is 100% the same… It would be great if we could exclude the host platform
from the input hashes…

On Tue, Mar 27, 2018 at 2:04 PM Linus Heckemann <notifications@github.com>
wrote:

> No. The derivation hashes will be different, and as a result the output
> hashes will also be different. In an ideal scenario the only differences
> between cross-compiled and natively-compiled outputs will be the store
> paths, but I highly doubt that we'll achieve that in practice.
>
> —
> You are receiving this because you commented.
>
>
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/21471#issuecomment-376500123>,
> or mute the thread
> <https://github.com/notifications/unsubscribe-auth/AADWloXVPFtZbrT_4rK4ySTA-nSuIEG_ks5tiirYgaJpZM4LXFz4>
> .
>
