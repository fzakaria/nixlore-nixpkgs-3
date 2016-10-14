From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Provide `python` symlink for Python3
Date: Fri, 14 Oct 2016 18:47:25 +0000
Message-ID: <19554.c253888311@nixpkgs.nixlore.dev>
In-Reply-To: <19554@nixpkgs.nixlore.dev>
References: <19554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19554#issuecomment-253888311
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This used to be a problem since python3 was higher priority, but may work
now that it's default.

On Fri, Oct 14, 2016, 20:44 Aneesh Agrawal notifications@github.com wrote:

> ## _@aneeshusa_ commented on this pull request.
> 
> In pkgs/development/interpreters/python/cpython/3.5/default.nix
> https://github.com/NixOS/nixpkgs/pull/19554:
> 
> > @@ -89,6 +89,9 @@ in stdenv.mkDerivation {
> 
> ```
>  # Python on Nix is not manylinux1 compatible. https://github.com/NixOS/nixpkgs/issues/18484
>  echo "manylinux1_compatible=False" >> $out/lib/${libPrefix}/_manylinux.py
> ```
> 
> +
> -    # Use Python3 as default python
> -    ln -s "$out/bin/python3" "$out/bin/python"
> 
> The python-wip branch is meant to sniff out breakage caused by Python3 as
> default on Hydra, so I've added this to ensure patchShebangs works. In
> the Python3-as-default future (where the default install doesn't include
> Python2), we'll need this to provide a python executable. As I mentioned
> in the issue, we should also stop python2 from installing a python
> executable to allow simultaneous installations, but IMO that can wait as
> well (shouldn't affect Hydra results).
> 
> Confusion with any change like this is inevitable; I think the best way to
> address it is to wait until next release to do the actual switchover, and
> to clearly mark this as a breaking change in the release notes.
> 
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/19554, or mute the thread
> https://github.com/notifications/unsubscribe-auth/AAHtgy-H4f9oGdYoZQD8SHe6OIMCOjGmks5qz82BgaJpZM4KXSMf
> .
