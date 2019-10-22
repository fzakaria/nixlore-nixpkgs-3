From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Difficulty using pip in a venv
Date: Tue, 22 Oct 2019 11:05:52 +0000
Message-ID: <71178.c544910244@nixpkgs.nixlore.dev>
In-Reply-To: <71178@nixpkgs.nixlore.dev>
References: <71178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71178#issuecomment-544910244
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do *not* use `nix-shell -p python37Packages.pip python37Packages.virtualenv`. That will cause Python's setup hook to run, exporting `PYTHONPATH`. If you need an application or environment, use `nix run`. For an environment, use `python.withPackages`.

There is an issue with `pipenv` that a certain commit wraps it with `PYTHONPATH` which is bad.
