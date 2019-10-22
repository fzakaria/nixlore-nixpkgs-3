From: "Kaali" <Kaali@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Difficulty using pip in a venv
Date: Tue, 22 Oct 2019 05:36:39 +0000
Message-ID: <71178.c544811689@nixpkgs.nixlore.dev>
In-Reply-To: <71178@nixpkgs.nixlore.dev>
References: <71178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71178#issuecomment-544811689
X-GitHub-Login: Kaali
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it's a problem with nix, that breaks `virtualenv` and thus also `pipenv`. As far as I understand the problem seems to be that Python wrapper will always push the nix installed `pip` as the first item in `PYTHONPATH` even though `virtualenv` tries to override it.

It can be repeated easily by running:
```
$ nix-shell -p python37Packages.pip python37Packages.virtualenv
$ virtualenv --no-site-packages venv
$ venv/bin/python -c "import pprint; import sys; pprint.pprint(sys.path)" 
```

You can see that nix `pip` is still in the path even though the `virtualenv` installed its own `pip`. Now if the environment is activated, the `pip` command in PATH is `venv/bin/pip` which expects the new import that people in this issue is sedding. But as the nix `pip` is forced, the import doesn't work as that version of `pip` is incompatible with the binary/script.
