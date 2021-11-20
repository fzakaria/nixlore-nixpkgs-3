From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: micro: -version commit hash missing
Date: Sat, 20 Nov 2021 02:38:12 +0000
Message-ID: <54192.c974579503@nixpkgs.nixlore.dev>
In-Reply-To: <54192@nixpkgs.nixlore.dev>
References: <54192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54192#issuecomment-974579503
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's the current behavior:

```
$ nix run nixpkgs#micro -- --version
Version: 2.0.10
Commit hash: v2.0.10
Compiled on Unknown
```

And looking at the expression for it, yep we populate our source "revision" into the build, but here it's the git tag v2.0.10 (which in theory could change, more of a ref than a rev).

Anyway.

This seems sufficient for bug reporting, but if this seems like a disservice to our users/their developers, we can look into grabbing the git revision itself.  Offhand I think simplest would be to keep it alongside the source info and bump along with source info when updating to new version, but that's a bit of a pain and not really helpful unless they change their tags often.
(and helpful update bots may miss updating this)

Closing, but if this seems like a problem let me know! Thanks for reporting!
