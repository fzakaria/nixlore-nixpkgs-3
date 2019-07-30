From: "rawkode" <rawkode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pipenv fails to create virtualenv outside of `nix-shell`
Date: Tue, 30 Jul 2019 15:00:55 +0000
Message-ID: <48107.c516458494@nixpkgs.nixlore.dev>
In-Reply-To: <48107@nixpkgs.nixlore.dev>
References: <48107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48107#issuecomment-516458494
X-GitHub-Login: rawkode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tried this on unstable, unfortunately it still fails:

```
Creating a virtualenv for this project…
Pipfile: /home/rawkode/Code/src/github.com/rawkode/influxdb-crime-san-francisco/Pipfile
Using /nix/store/10rqw9cx8x2knwdaxhlyb4drla8v8zzk-python3-3.7.4/bin/python3.7 (3.7.4) to create virtualenv…
⠋ Creating virtual environment...
✘ Failed creating virtual environment 
[pipenv.exceptions.VirtualenvCreationException]:   File "/nix/store/464wvp9rz43nsv4haxcgyma39ahxzq7n-pipenv-2018.11.26/lib/python3.7/site-packages/pipenv/cli/command.py", line 254, in install
[pipenv.exceptions.VirtualenvCreationException]:       editable_packages=state.installstate.editables,
[pipenv.exceptions.VirtualenvCreationException]:   File "/nix/store/464wvp9rz43nsv4haxcgyma39ahxzq7n-pipenv-2018.11.26/lib/python3.7/site-packages/pipenv/core.py", line 1741, in do_install
[pipenv.exceptions.VirtualenvCreationException]:       pypi_mirror=pypi_mirror,
[pipenv.exceptions.VirtualenvCreationException]:   File "/nix/store/464wvp9rz43nsv4haxcgyma39ahxzq7n-pipenv-2018.11.26/lib/python3.7/site-packages/pipenv/core.py", line 574, in ensure_project
[pipenv.exceptions.VirtualenvCreationException]:       pypi_mirror=pypi_mirror,
[pipenv.exceptions.VirtualenvCreationException]:   File "/nix/store/464wvp9rz43nsv4haxcgyma39ahxzq7n-pipenv-2018.11.26/lib/python3.7/site-packages/pipenv/core.py", line 506, in ensure_virtualenv
[pipenv.exceptions.VirtualenvCreationException]:       python=python, site_packages=site_packages, pypi_mirror=pypi_mirror
[pipenv.exceptions.VirtualenvCreationException]:   File "/nix/store/464wvp9rz43nsv4haxcgyma39ahxzq7n-pipenv-2018.11.26/lib/python3.7/site-packages/pipenv/core.py", line 935, in do_create_virtualenv
[pipenv.exceptions.VirtualenvCreationException]:       extra=[crayons.blue("{0}".format(c.err)),]
[pipenv.exceptions.VirtualenvCreationException]: /nix/store/10rqw9cx8x2knwdaxhlyb4drla8v8zzk-python3-3.7.4/bin/python3.7: No module named virtualenv

Failed to create virtual environment.
```

Installing pipenv with `home-manager`:

```
{ config, pkgs, ... }:

with pkgs;
{
  home.packages = (with pkgs; [
    pipenv
  ]);
}
```
