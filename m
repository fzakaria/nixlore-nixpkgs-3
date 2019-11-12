From: "zupo" <zupo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pipenv broken on nixos-19.09
Date: Tue, 12 Nov 2019 19:43:04 +0000
Message-ID: <73254.c553082222@nixpkgs.nixlore.dev>
In-Reply-To: <73254@nixpkgs.nixlore.dev>
References: <73254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73254#issuecomment-553082222
X-GitHub-Login: zupo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, of course, and the sandbox does not have network access either, so yes, installing `requests` wouldn't work.

What could potentially work is installing `pyjokes` ([which does not have dependencies](https://github.com/pyjokes/pyjokes/blob/master/pyjokes/__init__.py#L30)) from a local tarball that was put in place before the `checkPhase`. I don't know if this is possible.

Yet another option is to ship a dummy python package with the `pipenv` pkg, that we can install locally with `pipenv install -e path/to/dummy/package`.
