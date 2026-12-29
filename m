From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.pymongo: 4.19.0 -> 4.20.3
Date: Tue, 29 Dec 2026 17:17:44 +0000
Message-ID: <606098.c8193657535@nixpkgs.nixlore.dev>
In-Reply-To: <606098@nixpkgs.nixlore.dev>
References: <606098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606098#issuecomment-8193657535
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229171744.R2d6BF56vy2n7egZlUqfFVrM18D38MS5v3N3PDIa8KE@z>

> Checked upstream changes, built this (cherry-picked onto master) and the passthru tests. Only failure is in moto (thus reverse dependency celery)
> 
> ```
>        > FAILED tests/test_ssm/test_ssm_ec2_integration.py::test_ssm_get_latest_ami_by_path - botocore.exceptions.ClientError: An error occurred (InvalidAMIID.NotFound) ...
>        > = 1 failed, 12563 passed, 47 skipped, 2 xfailed, 37 warnings in 169.04s (0:02:49) =
>        For full logs, run:
>          nix log /nix/store/lvcrn7q483w1pd045jjn5v4hlpx37hfq-python3.14-moto-5.2.7.drv
> ```

The error (bad AWS ID) is coming from `botocore` when called indirectly from a mock. I haven't been able to reproduce this. 

~I see that `awscli` is now out of sync with `boto3`/`botocore` and that's not supposed to happen.~

UPDATE: `awscli` is EOL marked for removal in 27.05, so that's not likely the cause.

@anthonyroussel any thoughts on this failure?
