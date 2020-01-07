From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Updates to awscli, botocore, boto3
Date: Tue, 07 Jan 2020 21:14:57 +0000
Message-ID: <77254.c571776158@nixpkgs.nixlore.dev>
In-Reply-To: <77254@nixpkgs.nixlore.dev>
References: <77254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77254#issuecomment-571776158
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

real issue is that the python2 interpreter is getting called:
```
  File "/nix/store/wsp0hvpba4bbk0vwirgibdrs82mfnyvc-python2.7-future-0.18.2/lib/python2.7/site-packages/reprlib/__init__.py", line 7, in <module>
    raise ImportError('This package should not be accessible on Python 3. '
```
you most likely have python2 packages in the same environment
