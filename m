From: "zetok" <zetok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `git-with-svn` fails to build
Date: Wed, 17 Oct 2018 14:32:04 +0000
Message-ID: <48302.c430652547@nixpkgs.nixlore.dev>
In-Reply-To: <48302@nixpkgs.nixlore.dev>
References: <48302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48302#issuecomment-430652547
X-GitHub-Login: zetok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
/nix/store/nii7pk6pv4x4as7vsxbvwyzjn67vax6r-bash-4.4-p23/bin/bash: line 41: ./check_bindir: Permission denied
```

This line sounds like a simple file permission error when the builder doesn't have the permission to access whatever it tries to access.

It does make one wonder why by default not only it tries to access stuff it doesn't have the permission to access, but more importantly, why something that shouldn't be allowed seems to work just fine on hydra.
