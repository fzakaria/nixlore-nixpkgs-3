From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] khal: add setuptools_scm to dependencies
Date: Mon, 14 Mar 2016 14:41:33 +0000
Message-ID: <13917.c196342467@nixpkgs.nixlore.dev>
In-Reply-To: <13917@nixpkgs.nixlore.dev>
References: <13917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13917#issuecomment-196342467
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AFAIU, [`setuptools_scm`](https://github.com/pypa/setuptools_scm) lets upstream developers use their version control system to assign numbers to releases without changing their `setup.py`. `khal` [uses that](https://github.com/geier/khal/blob/master/setup.py#L41) so `setuptools_scm` is a build-time dependency of `khal`. Before my [change to `vdirsyncer`](https://github.com/NixOS/nixpkgs/pull/13911), things were working fine because `vdirsyncer` had `setuptools_scm` as a runtime dependency. But I fixed that because `setuptools_scm` is not needed at runtime, only when building vdirsyncer. This PR, re-adds `setuptools_scm` as dependency to `khal`, but this time only at build-time, not at runtime.
