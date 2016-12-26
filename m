From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] ddclient: Make it work.
Date: Mon, 26 Dec 2016 23:51:30 +0000
Message-ID: <21417.c269249870@nixpkgs.nixlore.dev>
In-Reply-To: <21417@nixpkgs.nixlore.dev>
References: <21417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21417#issuecomment-269249870
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Default fix; okay. If it's the majority then let's go with making it easy.

Comparison fix; does it fail when someone doesn't set a path? I did not
really test that too much because I use the feature of an alternate path.

Any other thoughts?

On Mon, Dec 26, 2016, 18:43 Svein Ove Aas <notifications@github.com> wrote:

> I think the point behind the comparison was to detect if someone (like me)
> wanted to place a full config file somewhere instead of using the options.
> This keeps any secrets out of the Nix store. Will this change that?
>
> No. It fixes a false negative, I don't see how it could add any false
> positives.
>
> As for the rest of it... I wouldn't object strongly to making the lack of
> an explicit server a fatal error instead of silently constructing a
> non-working configuration, but I stand by my patch. Users of ddclient on
> different OSs do not need to explicitly state their server, if they use
> Dyn, and IMO therefore neither should we.
>
> A number of the example configs you can look up won't even include their
> server address, since it's the default, so it might be a mite confusing if
> it's needed.
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/21417#issuecomment-269249538>, or mute
> the thread
> <https://github.com/notifications/unsubscribe-auth/AAK5DMGcpqjVuwwiEbZPwo2l5z0N5pC_ks5rMFEngaJpZM4LVepR>
> .
>
