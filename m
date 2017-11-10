From: "Moredread" <Moredread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: singularity: update to 2.4
Date: Fri, 10 Nov 2017 05:17:39 +0000
Message-ID: <31343.c343377297@nixpkgs.nixlore.dev>
In-Reply-To: <31343@nixpkgs.nixlore.dev>
References: <31343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31343#issuecomment-343377297
X-GitHub-Login: Moredread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've_ made progress on top of the work of @jbedo at https://github.com/NixOS/nixpkgs/commit/a746ee81360b441a8e818cefffbd50ef39f900df. I've identified a few more dependencies, and we need to patch even more scripts...

It seems though, that wrapping the scripts interferes with the way some of the cli scripts run 'libexec/singularity/cli/action_argparser.sh'. E.g. running singularity build fails with

``` 
/nix/store/ik1dsl6a6116rb4g8myhyb4y2zlq3lc6-singularity-2.4/libexec/singularity/cli/.action_argparser.sh-wrapped: line 20: message: command not found
```

_message_ is defined in _libexec/singularity/functions_, which is sourced by the _*.exec_ scripts. When the _action_argparser.sh_ wrapper is sourced later in the script this isn't propagated though. I'm not sure what goes wrong there, but I guess 'sourcing' with '_. $FOO_' doesn't propagate stuff to scripts called by _$FOO_.

One option would be not to wrap _action_argparser.sh_ and patching stuff manually, but maybe you have a better idea.

Another issue is, that some functionality relies on suid binaries. We could use the NixOS suid wrapper scripts, but the path to the suid binaries is hardcoded. On the other hand most stuff should work without it, and is more relevant for a productive deployment in a cluster (I think).
