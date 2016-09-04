From: "moyamo" <moyamo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: exec -a broken on coreutils
Date: Sun, 04 Sep 2016 10:59:00 +0000
Message-ID: <17267.c244596490@nixpkgs.nixlore.dev>
In-Reply-To: <17267@nixpkgs.nixlore.dev>
References: <17267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17267#issuecomment-244596490
X-GitHub-Login: moyamo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems this problem can be bypassed by appending `/<program name>` to `argv[0]`. e.g.
```
$ bash -c 'exec -a name sleep 10'
name: unknown program ‘name’
Try 'name --help' for more information.
$ bash -c 'exec -a "name/sleep" sleep 10'
# Terminal sleeps for 10 seconds
```
