From: "yrashk" <yrashk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luigi: enable local modules discovery
Date: Tue, 18 Dec 2018 13:23:13 +0000
Message-ID: <51901.c448219319@nixpkgs.nixlore.dev>
In-Reply-To: <51901@nixpkgs.nixlore.dev>
References: <51901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51901#issuecomment-448219319
X-GitHub-Login: yrashk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Your point makes sense. However, the experience of an oblivious newcomer is
that one of "copy pasting command line examples from the official
documentation" doesn't work. What's a worse trade-off?

Can we expose the impure version by default and allow the previous version
to be enabled with a flag, for example?

On Tue, Dec 18, 2018, 8:15 PM Benjamin Hipple <notifications@github.com
wrote:

> *@bhipple* commented on this pull request.
> ------------------------------
>
> In pkgs/applications/networking/cluster/luigi/default.nix
> <https://github.com/NixOS/nixpkgs/pull/51901#discussion_r242531516>:
>
> > @@ -19,6 +19,9 @@ python3Packages.buildPythonApplication rec {
>    # Requires tox, hadoop, and google cloud
>    doCheck = false;
>
> +  # This enables accessing modules stored in cwd
> +  makeWrapperArgs = ["--prefix PYTHONPATH . :"];
>
> At first glance this approach seems a little impure. If you're testing
> user-provided python modules in dev shouldn't you set PYTHONPATH on your
> own to your own modules, rather than have all invocations of luigi add .,
> wherever that may be? Once you have your module ready to go to production,
> it seems like the best way might be to package it properly and add it as a
> dependency of luigi (perhaps via an extra plugins attribute), as we do for
> things like git plugins?
>
> —
> You are receiving this because you authored the thread.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/51901#pullrequestreview-186061310>,
> or mute the thread
> <https://github.com/notifications/unsubscribe-auth/AAABxHTpy3WhWtXKmbm_1LsdqRXL19Lzks5u6OqNgaJpZM4ZPBdO>
> .
>
