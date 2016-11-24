From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update to docker 1.13.x
Date: Thu, 24 Nov 2016 21:57:24 +0000
Message-ID: <20656.c262849064@nixpkgs.nixlore.dev>
In-Reply-To: <20656@nixpkgs.nixlore.dev>
References: <20656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20656#issuecomment-262849064
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The one other thing I forgot to mention, if overriding derivations does not
work(look overrideDerivation), we can ship multiple versions of runc and
containerd(copy expressions, with a new name, expose in all-packages.nix),
and name them differently like we have for many packages(nodejs as one
example). We could name them for example runc-docker and containerd-docker.

On Thu, Nov 24, 2016, 10:45 PM Jaka Hudoklin <jakahudoklin@gmail.com> wrote:

> Please look on GitHub, I have rephrased my comment a bit, first it was
> written in a rush(and GitHub does not send emails for updates). Sorry for
> that.
>
> On Thu, Nov 24, 2016, 10:47 AM Vincent Demeester <notifications@github.com>
> wrote:
>
> But we have separated packages for runs and containers, why did you put
> them all into docker nix expression?
>
> So about that, there is a few reasons why I made that change.
>
> For each docker release, it depends on specific version of containerd,
> runc, etc.. If you're not running the right version of it, you might
> encounter weird bugs and it might be tricky to debug or get help/support
> because of that.
>
> Although package containerd and runc on their own is a good idea —
> because they can be used without docker — I'm don't really like the way
> it's currently done :
>
>    - containerd and runc are *copied* in docker-runc and docker-containerd
>    /docker-containerd-shim and packaged in the final docker package —
>    this feels weird to me. Going on that path, it would make more sence to not
>    do that (and not including docker-runc and docker-containerd* in the
>    package), and use daemon flags to tell docker where to find the
>    runtime and the containerd socket).
>    - (*I might be wrong on that one*) as far as I can tell, I cannot *pin*
>    a certain version of runc and containerd for this specific package.
>    Let say I update runc and containerd to the right version (and I think
>    I will, probably in separate PRs) and I depend on it. As containerd
>    and runc are separate project, they could be released differently
>    (most often, …). They could (sholud?) be updated separately from docker
>    in nixpkgs (especially runc which is an oci project). And thus, I have
>    no guarantee that the docker-runc and docker-containerd for this
>    specific version of docker will stay the same and the one that work
>    and should be shipped with docker. And then again, you could run into
>    really weird bugs.
>
> You can update runc and containerd, and use latest stable release. If
> docker's release process is bad, it does not mean we have to do equal.
>
> I don't think there is good or bad release process. See this (packaging)
> as an embedded use of runc, containerd, etc..
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/20656#issuecomment-262733466>, or mute
> the thread
> <https://github.com/notifications/unsubscribe-auth/AAjvS6kQ-QabuIDTrW8a46wbcyHtNHIPks5rBV0ygaJpZM4K6zkA>
> .
>
>
