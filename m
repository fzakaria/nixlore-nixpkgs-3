From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dvc: init at 0.24.3
Date: Tue, 29 Jan 2019 01:17:32 +0000
Message-ID: <54530.c458368361@nixpkgs.nixlore.dev>
In-Reply-To: <54530@nixpkgs.nixlore.dev>
References: <54530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54530#issuecomment-458368361
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have this problem: https://github.com/iterative/dvc/issues/1509#issuecomment-458366390

The issue is that `dvc` is Python application that uses the `entry_points` configuration to convert the libray module `dvc` into a callable script. This is usually fine as Nix figures it out and creates `result/bin/dvc` and `result/bin/.dvc-wrapped`.

However the problem is that within `dvc` they try to do a fork+exec on the `dvc` program. They do this here: https://github.com/iterative/dvc/blob/master/dvc/daemon.py#L66-L90

Basically try try to get the Python executable with with `sys.executable` and perform fork and exec of `python -m dvc daemon -q`.

Initially this did not work because within the Nix built package there was no way to find the `dvc` library module. Now that they have done https://github.com/iterative/dvc/pull/1531 they can find it, but the executed subprocess cannot load any of the Python dependencies like `colorama`.

I'm not sure what's the best way to solve this problem.

@FRidh are you able to help here?
