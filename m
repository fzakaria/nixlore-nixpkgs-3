From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Python: add sitecustomize.py, listen to NIX_PYTHONPATH
Date: Thu, 11 Jul 2019 22:26:41 +0000
Message-ID: <64634.c510676683@nixpkgs.nixlore.dev>
In-Reply-To: <64634@nixpkgs.nixlore.dev>
References: <64634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64634#issuecomment-510676683
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a really neat idea - I've been doing something similar in a much hackier way to get virtualenvs to work with less hassle - simply using `sitecustomize.py` to re-sort all of the paths beginning with `/nix/` to the "end" of `sys.path`.

Moving towards preferring `PYTHONPATH` provided packages over nix-provided ones... is there a worry this will threaten the "integrity" (for want of a better word) of nix-provided python applications?
