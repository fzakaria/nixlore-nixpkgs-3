From: "Gabriella439" <Gabriella439@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/virtualbox-image: format bool params to on/off
Date: Sat, 22 Feb 2020 16:24:12 +0000
Message-ID: <80807.c589972061@nixpkgs.nixlore.dev>
In-Reply-To: <80807@nixpkgs.nixlore.dev>
References: <80807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80807#issuecomment-589972061
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@yegortimoshenko: Would it be possible to preserve the original inline definitions of the default arguments to `toGNUCommandLine`?  In other words, you could still export copies of these utilities from the `lib/cli.nix` file, but leave the default arguments undisturbed.

The rationale is that the default arguments are set up so that overriding the behavior of one default arguments will be reflected in the behavior of other default arguments.

For example, suppose that a user wanted to remove the behavior where keys with one character are prefixed with just one hyphen.  Currently, on `master`, they can do this:

```
toGNUCommandLine { mkOptionName = k: "--${k}"; } { f = [ 1 2 ]; }

= [ "--f", "1", "--f", "2" ]
```

... and that works because overriding `mkOptionName` will also override the behavior of the default implementation of `mkList`.  However, after this change that would no longer work and it would instead produce:

```
toGNUCommandLine { mkOptionName = k: "--${k}"; } { f = [ 1 2 ]; }

= [ "-f", "1", "-f", "2" ]
```
