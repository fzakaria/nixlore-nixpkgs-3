From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] django-extensions: 2.1.4 -> 2.2.1
Date: Sat, 07 Sep 2019 17:08:56 +0000
Message-ID: <68004.c529126693@nixpkgs.nixlore.dev>
In-Reply-To: <68004@nixpkgs.nixlore.dev>
References: <68004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68004#issuecomment-529126693
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On macos 10.13:
```
=================================== FAILURES ===================================
___________________________ test_with_template_dirs ____________________________

capsys = <_pytest.capture.CaptureFixture object at 0x10b960810>
settings = <pytest_django.fixtures.SettingsWrapper object at 0x10b960b50>
tmpdir_factory = TempdirFactory(_tmppath_factory=TempPathFactory(_given_basetemp=None, _trace=<pluggy._tracing.TagTracerSub object at 0...50>, _basetemp=PosixPath('/private/tmp/nix-build-python3.7-django-extensions-2.2.1.drv-0/pytest-of-nixbld1/pytest-0')))

    def test_with_template_dirs(capsys, settings, tmpdir_factory):
        templates_dirs_path = tmpdir_factory.getbasetemp().strpath
        template_path = os.path.join(templates_dirs_path, 'fixme.html')
        settings.TEMPLATES[0]['DIRS'] = [templates_dirs_path]
        with open(template_path, 'w') as f:
            f.write('''{# FIXME This is a comment. #}
    {# TODO Do not show this. #}''')

        call_command('notes', '--tag=FIXME')
        out, err = capsys.readouterr()

>       assert '{}:\n  * [  1] FIXME This is a comment.'.format(template_path) in out
E       AssertionError: assert '/private/tmp/nix-build-python3.7-django-extensions-2.2.1.drv-0/pytest-of-nixbld1/pytest-0/fixme.html:\n  * [  1] FIXME This is a comment.' in '/private/tmp/nix-build-python3.7-django-extensions-2.2.1.drv-0/source/django_extensions/admin/__init__.py:\n  * [121]...s/management/jobs.py:\n  * [107] FIXME HACK: make sure the project dir is on the path when executed as ./manage.py\n\n'
E        +  where '/private/tmp/nix-build-python3.7-django-extensions-2.2.1.drv-0/pytest-of-nixbld1/pytest-0/fixme.html:\n  * [  1] FIXME This is a comment.' = <built-in method format of str object at 0x109ecdbd0>('/private/tmp/nix-build-python3.7-django-extensions-2.2.1.drv-0/pytest-of-nixbld1/pytest-0/fixme.html')
E        +    where <built-in method format of str object at 0x109ecdbd0> = '{}:\n  * [  1] FIXME This is a comment.'.format

tests/management/commands/test_notes.py:34: AssertionError
```
seems confused about its working dir etc.
