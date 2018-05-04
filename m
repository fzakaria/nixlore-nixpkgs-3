From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: in nix-shell, 'pipenv install' etc. fail with "ModuleNotFoundError: No module named 'pip._internal'"
Date: Fri, 04 May 2018 04:20:40 +0000
Message-ID: <39558.c386502372@nixpkgs.nixlore.dev>
In-Reply-To: <39558@nixpkgs.nixlore.dev>
References: <39558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39558#issuecomment-386502372
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This can be worked around by setting `PYTHONPATH` to your virtual env path:
`export PYTHONPATH=$(pipenv --venv)/lib/python3.6/site-packages/:$PYTHONPATH `
