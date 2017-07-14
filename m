From: "wizzup" <wizzup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Cleanup pkgs/top-level/python-packages.nix
Date: Fri, 14 Jul 2017 10:41:56 +0000
Message-ID: <27379.c315329681@nixpkgs.nixlore.dev>
In-Reply-To: <27379@nixpkgs.nixlore.dev>
References: <27379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27379#issuecomment-315329681
X-GitHub-Login: wizzup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh This 0d16766 is ok with `nix-shell -p`

    $ nix-shell -I nixpkgs=/nix/nixpkgs -p pythonPackages.django_tagging

    [nix-shell:/nix/nixpkgs]$

 but failed on `nox-review`.

    $ nix-shell -p nox --run 'nox-review wip'
    error: while evaluating anonymous function at /nix/nixpkgs/lib/meta.nix:47:54, called from /nix/nixpkgs/lib/attrsets.nix:199:52:
    while evaluating ‘isDerivation’ at /nix/nixpkgs/lib/attrsets.nix:295:18, called from /nix/nixpkgs/lib/meta.nix:47:62:
    while evaluating the attribute ‘django_tagging_0_3’ at /nix/nixpkgs/pkgs/top-level/python-packages.nix:9943:3:
    while evaluating ‘override’ at /nix/nixpkgs/lib/customisation.nix:78:20, called from /nix/nixpkgs/pkgs/top-level/python-packages.nix:9943:24:
    while evaluating ‘makeOverridable’ at /nix/nixpkgs/lib/customisation.nix:72:24, called from /nix/nixpkgs/lib/customisation.nix:78:29:
    anonymous function at /nix/nixpkgs/pkgs/development/python-modules/django_tagging/default.nix:1:1 called with unexpected argument ‘name’, at /nix/nixpkgs/lib/customisation.nix:74:12
    Traceback (most recent call last):
      File "/nix/store/kdfayij6fxnmgdly9l9zyl0np6wgp4gc-nox-0.0.5/bin/.nox-review-wrapped", line 12, in <module>
        sys.exit(cli())
      File "/nix/store/nn3d0x4q24ba5h42b1lqrxxf9m3p1gb5-python3.6-click-6.7/lib/python3.6/site-packages/click/core.py", line 722, in __call__
        return self.main(*args, **kwargs)
      File "/nix/store/nn3d0x4q24ba5h42b1lqrxxf9m3p1gb5-python3.6-click-6.7/lib/python3.6/site-packages/click/core.py", line 697, in main
        rv = self.invoke(ctx)
      File "/nix/store/nn3d0x4q24ba5h42b1lqrxxf9m3p1gb5-python3.6-click-6.7/lib/python3.6/site-packages/click/core.py", line 1066, in invoke
        return _process_result(sub_ctx.command.invoke(sub_ctx))
      File "/nix/store/nn3d0x4q24ba5h42b1lqrxxf9m3p1gb5-python3.6-click-6.7/lib/python3.6/site-packages/click/core.py", line 895, in invoke
        return ctx.invoke(self.callback, **ctx.params)
      File "/nix/store/nn3d0x4q24ba5h42b1lqrxxf9m3p1gb5-python3.6-click-6.7/lib/python3.6/site-packages/click/core.py", line 535, in invoke
        return callback(*args, **kwargs)
      File "/nix/store/nn3d0x4q24ba5h42b1lqrxxf9m3p1gb5-python3.6-click-6.7/lib/python3.6/site-packages/click/decorators.py", line 17, in new_func
        return f(get_current_context(), *args, **kwargs)
      File "/nix/store/kdfayij6fxnmgdly9l9zyl0np6wgp4gc-nox-0.0.5/lib/python3.6/site-packages/nox/review.py", line 82, in wip
        packages('.'))
      File "/nix/store/kdfayij6fxnmgdly9l9zyl0np6wgp4gc-nox-0.0.5/lib/python3.6/site-packages/nox/nixpkgs_repo.py", line 81, in packages
        universal_newlines=True)
      File "/nix/store/v96ayp4hp476fqabmx86vgvwcn8wb7f9-python3-3.6.1/lib/python3.6/subprocess.py", line 336, in check_output
        **kwargs).stdout
      File "/nix/store/v96ayp4hp476fqabmx86vgvwcn8wb7f9-python3-3.6.1/lib/python3.6/subprocess.py", line 418, in run
        output=stdout, stderr=stderr)
    subprocess.CalledProcessError: Command '['nix-env', '-f', '.', '-qaP', '--out-path', '--show-trace']' returned non-zero exit status 1.

Is it OK?
