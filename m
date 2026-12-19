From: "locnide" <locnide@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.panel: 1.10.0 -> 1.11.2, python3Packages.panel-material-ui: 0.16.7 -> 0.17.0
Date: Sat, 19 Dec 2026 03:16:43 +0000
Message-ID: <599003.c7859913469@nixpkgs.nixlore.dev>
In-Reply-To: <599003@nixpkgs.nixlore.dev>
References: <599003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599003#issuecomment-7859913469
X-GitHub-Login: locnide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I don’t really understand why a test fails for `python314Packages.imageio` on aarch64-darwin :
> > Failure log for imageio
> > ```
> > python3.14-imageio> =================================== FAILURES ===================================
> > python3.14-imageio> ___________________________ test_process_termination ___________________________
> > python3.14-imageio> 
> > python3.14-imageio> test_images = PosixPath('/nix/build/nix-3239-3731769007/source/.test_images')
> > python3.14-imageio> 
> >  python3.14-imageio>     @pytest.mark.skipif(IS_PYPY, reason="This test is flakey on Pypy.")
> > python3.14-imageio>     def test_process_termination(test_images):
> > ```
> > 
> > 
> >     
> >       
> >     
> > 
> >       
> >     
> > 
> >     
> >   
> > `imageio` does not have build failures [on hydra](https://hydra.nixos.org/job/nixpkgs/staging-next/python314Packages.imageio.aarch64-darwin)
> 
> Just add `test_process_termination` to `disabledTests`. If it's flaky on PyPi, it'll be flaky for us.
> 
> It's incredibly common to have tests that work when run by themselves on a development machine but fail on a busy server.

I’d prefer not to modify the `imagio` package in this PR. 
It seem that it now magically builds and there have been no build failure reported for this imageio test elsewhere.
