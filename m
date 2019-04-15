From: "callahad" <callahad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rapid-photo-downloader: 0.9.13 -> 0.9.14
Date: Mon, 15 Apr 2019 07:32:04 +0000
Message-ID: <59347.c483139807@nixpkgs.nixlore.dev>
In-Reply-To: <59347@nixpkgs.nixlore.dev>
References: <59347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59347#issuecomment-483139807
X-GitHub-Login: callahad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please run these doctests in a checkPhase.

I don't think that makes sense. If the author intended for them to run regularly, they'd be executed as part of `setup.py test`, but they aren't. They also have things like this comment in raphodo/devices.py:

> To run the doctests, ensure at least one camera is plugged in but not mounted!

...which then goes on to test paths that are hardcoded to match the author's environment (`/media/damon/`), as well as his Canon camera (`EOS_DIGITAL`).

Making these tests run and pass in the general case would require nontrivial patches against upstream.
