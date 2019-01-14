From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: switch-to-configuration not interpreted using perl
Date: Mon, 14 Jan 2019 01:08:48 +0000
Message-ID: <53672.c453882693@nixpkgs.nixlore.dev>
In-Reply-To: <53672@nixpkgs.nixlore.dev>
References: <53672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53672#issuecomment-453882693
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please report this upstream! I think https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git/commit/fs/binfmt_script.c?id=c2315c187fa0d3ab363fdebe22718170b40473e3 is the culprit but don't know enough about the kernel to fix it.

If someone is able to, verify that these cases work:

```
#!/usr/bin/env perl
use constant;
print 'ok';
```

and

```
#! /usr/bin/env perl
use constant;
print 'ok'
```
