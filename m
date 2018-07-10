From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pip2nix: package needs an older version of pip
Date: Tue, 10 Jul 2018 13:23:06 +0000
Message-ID: <43275.c403820055@nixpkgs.nixlore.dev>
In-Reply-To: <43275@nixpkgs.nixlore.dev>
References: <43275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43275#issuecomment-403820055
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you look in the log, it says:
```
Collecting pip<10,>=8 (from pip2nix==0.8.0.dev1)
  Downloading https://files.pythonhosted.org/packages/ac/95/a05b56bb975efa78d3557efa36acaf9cf5d2fd0ee0062060493687432e03/pip-9.0.3-py2.py3-none-any.whl (1.4MB)
Requirement already satisfied: configobj>=5 in /nix/store/ssiv9prn6yrr011raa2i421jb9d6p9xr-python3.6-configobj-5.0.6/lib/python3.6/site-packages (from pip2nix==0.8.0.dev1) (5.0.6)
Requirement already satisfied: click in /nix/store/s9xyjg4igvlk8mi7d360yn6dpz7lm2rf-python3.6-click-6.6/lib/python3.6/site-packages (from pip2nix==0.8.0.dev1) (6.6)
Requirement already satisfied: contexter in /nix/store/awa95kyjljs2qdhm7prkyw4jc4lhd2qp-python3.6-contexter-0.1.3/lib/python3.6/site-packages (from pip2nix==0.8.0.dev1) (0.1.3)
Requirement already satisfied: jinja2 in /nix/store/fnag4q6ky71gd7wp2jdg50hkms7zz2pv-python3.6-jinja2-2.8/lib/python3.6/site-packages (from pip2nix==0.8.0.dev1) (2.8)
Requirement already satisfied: six in /nix/store/kakjx6jqbj6r7cnfcgr0vw2q6jbikdf9-python3.6-six-1.10.0/lib/python3.6/site-packages (from configobj>=5->pip2nix==0.8.0.dev1) (1.10.0)
Requirement already satisfied: MarkupSafe in /nix/store/6mrigadm1f5nsgslvjlh9vjgikbny43h-python3.6-MarkupSafe-0.23/lib/python3.6/site-packages (from jinja2->pip2nix==0.8.0.dev1) (0.23)
Installing collected packages: pip, pip2nix
  Found existing installation: pip 10.0.1
    Uninstalling pip-10.0.1:
Could not install packages due to an EnvironmentError: [Errno 13] Permission denied: '/nix/store/cgsn3d8rq42ijdk3z6lygkrx02msfhiv-python3.6-bootstrapped-pip-10.0.1/lib/python3.6/site-packages/pip-10.0.1.dist-info/LICENSE.txt'
Consider using the `--user` option or check the permissions.
```
The Nix function for installing Python packages uses a special version of `pip`. which is currently version 10. In your case, you apparently need an older `pip`. No idea why, and I suggest as a first step trying to modify the dependency so it is fine with version 10.

Also note that actually this is not a Nixpkgs issue either, but a question about the `pip2nix` tool. Did you choose this tool on purpose? Did you try `pypi2nix`? See also the `pip` expression in `python-modules/` which passes `installFlags = [ "--ignore-installed" ];`.
