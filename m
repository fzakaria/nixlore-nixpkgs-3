From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amazon ec2: Make fetch-ec2-data more robust
Date: Wed, 30 Jul 2014 16:29:05 +0000
Message-ID: <3406.c50640798@nixpkgs.nixlore.dev>
In-Reply-To: <3406@nixpkgs.nixlore.dev>
References: <3406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3406#issuecomment-50640798
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, but it does work in conjunction with `--connect-timeout`:

```
$ curl --connect-timeout 10 --retry 3 -v http://invalid.org
* Rebuilt URL to: http://invalid.org/
* Hostname was NOT found in DNS cache
*   Trying 24.7.39.10...
* Connection timed out after 10000 milliseconds
* Closing connection 0
Warning: Transient problem: timeout Will retry in 1 seconds. 3 retries left.
...
```
