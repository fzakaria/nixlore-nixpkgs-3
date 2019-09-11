From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.labelbox: init at 2.1
Date: Wed, 11 Sep 2019 09:54:18 +0000
Message-ID: <68097.c530309727@nixpkgs.nixlore.dev>
In-Reply-To: <68097@nixpkgs.nixlore.dev>
References: <68097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68097#issuecomment-530309727
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you can use the master branch with a fixed commit.

On 11 September 2019 19:27:53 GMT+10:00, Rakesh Gupta <notifications@github.com> wrote:
>> I noticed that there were no tests ran, it appears that the pypi
>package doesn't include tests. I would pull source from
>https://github.com/Labelbox/labelbox-python so that tests are ran (this
>will help to know if the package is broken by one of it's dependencies
>being updated)
>
>Hi @jonringer , I had tried to take source from
>https://github.com/Labelbox/labelbox-python
>
>- release source on GitHub is showing version 0.0.2 (9 Sep 2018) . On
>https://pypi.org labelbox 2.0.1 (3 Sep 2019) is available. Also
>- when i tried to build labelbox-python from GitHub it used pipenv and
>is causing access related issues. not sure how to proceed on this.
>
>
>`Traceback (most recent call last):
>File
>"/nix/store/m7kvd3qg2dwl6kzp583f6bdc16d2hpps-pipenv-2018.11.26/bin/.pipenv-wrapped",
>line 11, in <module>
>    sys.exit(cli())
>File
>"/nix/store/m7kvd3qg2dwl6kzp583f6bdc16d2hpps-pipenv-2018.11.26/lib/python3.7/site-packages/pipenv/vendor/click/core.py",
>line 764, in __call__
>    return self.main(*args, **kwargs)
>File
>"/nix/store/m7kvd3qg2dwl6kzp583f6bdc16d2hpps-pipenv-2018.11.26/lib/python3.7/site-packages/pipenv/vendor/click/core.py",
>line 717, in main
>    rv = self.invoke(ctx)
>File
>"/nix/store/m7kvd3qg2dwl6kzp583f6bdc16d2hpps-pipenv-2018.11.26/lib/python3.7/site-packages/pipenv/vendor/click/core.py",
>line 1137, in invoke
>    return _process_result(sub_ctx.command.invoke(sub_ctx))
>File
>"/nix/store/m7kvd3qg2dwl6kzp583f6bdc16d2hpps-pipenv-2018.11.26/lib/python3.7/site-packages/pipenv/vendor/click/core.py",
>line 956, in invoke
>    return ctx.invoke(self.callback, **ctx.params)
>File
>"/nix/store/m7kvd3qg2dwl6kzp583f6bdc16d2hpps-pipenv-2018.11.26/lib/python3.7/site-packages/pipenv/vendor/click/core.py",
>line 555, in invoke
>    return callback(*args, **kwargs)
>File
>"/nix/store/m7kvd3qg2dwl6kzp583f6bdc16d2hpps-pipenv-2018.11.26/lib/python3.7/site-packages/pipenv/vendor/click/decorators.py",
>line 64, in new_func
>    return ctx.invoke(f, obj, *args, **kwargs)
>File
>"/nix/store/m7kvd3qg2dwl6kzp583f6bdc16d2hpps-pipenv-2018.11.26/lib/python3.7/site-packages/pipenv/vendor/click/core.py",
>line 555, in invoke
>    return callback(*args, **kwargs)
>File
>"/nix/store/m7kvd3qg2dwl6kzp583f6bdc16d2hpps-pipenv-2018.11.26/lib/python3.7/site-packages/pipenv/cli/command.py",
>line 408, in run
>command=command, args=args, three=state.three, python=state.python,
>pypi_mirror=state.pypi_mirror
>File
>"/nix/store/m7kvd3qg2dwl6kzp583f6bdc16d2hpps-pipenv-2018.11.26/lib/python3.7/site-packages/pipenv/core.py",
>line 2310, in do_run
>   three=three, python=python, validate=False, pypi_mirror=pypi_mirror,
>File
>"/nix/store/m7kvd3qg2dwl6kzp583f6bdc16d2hpps-pipenv-2018.11.26/lib/python3.7/site-packages/pipenv/core.py",
>line 574, in ensure_project
>    pypi_mirror=pypi_mirror,
>File
>"/nix/store/m7kvd3qg2dwl6kzp583f6bdc16d2hpps-pipenv-2018.11.26/lib/python3.7/site-packages/pipenv/core.py",
>line 489, in ensure_virtualenv
>    if not project.virtualenv_exists:
>File
>"/nix/store/m7kvd3qg2dwl6kzp583f6bdc16d2hpps-pipenv-2018.11.26/lib/python3.7/site-packages/pipenv/project.py",
>line 272, in virtualenv_exists
>   if self.pipfile_exists and os.path.exists(self.virtualenv_location):
>File
>"/nix/store/m7kvd3qg2dwl6kzp583f6bdc16d2hpps-pipenv-2018.11.26/lib/python3.7/site-packages/pipenv/project.py",
>line 437, in virtualenv_location
>    self._virtualenv_location = self.get_location_for_virtualenv()
>File
>"/nix/store/m7kvd3qg2dwl6kzp583f6bdc16d2hpps-pipenv-2018.11.26/lib/python3.7/site-packages/pipenv/project.py",
>line 294, in get_location_for_virtualenv
>    return str(get_workon_home().joinpath(self.virtualenv_name))
>File
>"/nix/store/m7kvd3qg2dwl6kzp583f6bdc16d2hpps-pipenv-2018.11.26/lib/python3.7/site-packages/pipenv/utils.py",
>line 1414, in get_workon_home
>    mkdir_p(str(expanded_path))
>File
>"/nix/store/m7kvd3qg2dwl6kzp583f6bdc16d2hpps-pipenv-2018.11.26/lib/python3.7/site-packages/pipenv/utils.py",
>line 864, in mkdir_p
>    mkdir_p(head)
>File
>"/nix/store/m7kvd3qg2dwl6kzp583f6bdc16d2hpps-pipenv-2018.11.26/lib/python3.7/site-packages/pipenv/utils.py",
>line 864, in mkdir_p
>    mkdir_p(head)
>File
>"/nix/store/m7kvd3qg2dwl6kzp583f6bdc16d2hpps-pipenv-2018.11.26/lib/python3.7/site-packages/pipenv/utils.py",
>line 864, in mkdir_p
>    mkdir_p(head)
>File
>"/nix/store/m7kvd3qg2dwl6kzp583f6bdc16d2hpps-pipenv-2018.11.26/lib/python3.7/site-packages/pipenv/utils.py",
>line 869, in mkdir_p
>    os.mkdir(newdir)
>PermissionError: [Errno 13] Permission denied: '/homeless-shelter'
>`
>
>
>--
>You are receiving this because you were mentioned.
>Reply to this email directly or view it on GitHub:
>https://github.com/NixOS/nixpkgs/pull/68097#issuecomment-530299851

--
Sent from my Android device with K-9 Mail. Please excuse my brevity.
