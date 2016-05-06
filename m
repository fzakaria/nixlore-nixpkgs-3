From: "RonnyPfannschmidt" <RonnyPfannschmidt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tox package broken
Date: Fri, 06 May 2016 09:46:15 +0000
Message-ID: <15224.c217399356@nixpkgs.nixlore.dev>
In-Reply-To: <15224@nixpkgs.nixlore.dev>
References: <15224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15224#issuecomment-217399356
X-GitHub-Login: RonnyPfannschmidt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

after taking a look at the wrapper, im reasonably certain tox should not passenv the pythonpath since it makes new virtualenvs that should just work

my understanding is, that tox in nix breaks because pip invocations will see tox pythonpath instead of the real virtualenv pythonpath

as far as i can tell this is impossible to fix without changing completely how nix composes the pythonpath
