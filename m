From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: wrapped python packages don't propagate their PYTHONPATH
Date: Tue, 13 Aug 2019 11:59:21 +0000
Message-ID: <23676.c520805415@nixpkgs.nixlore.dev>
In-Reply-To: <23676@nixpkgs.nixlore.dev>
References: <23676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23676#issuecomment-520805415
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Subprocess should not inherit `PYTHONPATH` because it will cause breakage when other Python applications inherit `PYTHONPATH`. We now have `NIX_PYTHONPATH` in a `sitecustomize.py` that is automatically unset, thus preventing leaking. This is currently only used in `buildEnv`. We should use this eventually elsewhere as well.

Related tickets:
- #16591
- #11423 (which kind of requests the opposite)
