From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix byobu, closes #14443
Date: Sat, 18 Feb 2017 07:50:54 +0000
Message-ID: <22774.c280829503@nixpkgs.nixlore.dev>
In-Reply-To: <22774@nixpkgs.nixlore.dev>
References: <22774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22774#issuecomment-280829503
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What is `${BYOBU_PYTHON}` , where is it set? If it hasn't been fixed during building it will remain open for impurities. Its funny actually, wrapping a wrapper :)

Edit:

Indeed, that is why `python.withPackages` won't work. That will only work when a reference is created e.g. because a shebang is patched.

So, if you use `--set PYTHONPATH` you need to make sure as well that it uses a pure Python, and therefore you should add `python` to `PATH`. (or `pythonEnv` and discard `--set PYTHONPATH`).
