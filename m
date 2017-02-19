From: "edanaher" <edanaher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Python: deterministic interpreters
Date: Sun, 19 Feb 2017 21:59:05 +0000
Message-ID: <22585.c280952812@nixpkgs.nixlore.dev>
In-Reply-To: <22585@nixpkgs.nixlore.dev>
References: <22585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22585#issuecomment-280952812
X-GitHub-Login: edanaher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good to me; nvr is nice and fast, and there's only a single EROFS:
```
[nix-shell:~/nixpkgs]$ strace nvr  2>&1 | grep EROFS
open("/nix/store/33mqlj6pchixmkraylrxm22zia5ji0sc-python3-3.5.2/lib/python3.5/__pycache__/_sysconfigdata.cpython-35.pyc.140390896732008", O_WRONLY|O_CREAT|O_EXCL|O_CLOEXEC, 0644) = -1 EROFS (Read-only file system)
```
I still find it a little strange that that file is still attempting to be re-cached, but it's not a significant performance issue.  If you're not seeing determinism issues with it, I certainly don't see any problem.
