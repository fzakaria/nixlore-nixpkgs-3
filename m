From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Python: add sitecustomize.py, listen to NIX_PYTHONPATH
Date: Fri, 12 Jul 2019 20:47:55 +0000
Message-ID: <64634.c511028279@nixpkgs.nixlore.dev>
In-Reply-To: <64634@nixpkgs.nixlore.dev>
References: <64634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64634#issuecomment-511028279
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh my point is just that users may have custom entries in their runtime environment's `PYTHONPATH` and if these now get prioritized in front of `NIX_PYTHONPATH` entries, `$ some-python-based-cli-tool` may have one of its dependencies instead resolved to the runtime environment's and break.

It's possible I've misunderstood how this is being handled with `makeWrapper` though.
