From: "chaoflow" <chaoflow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python-wrapper broken by recent re-factoring
Date: Fri, 27 Jun 2014 06:56:47 +0000
Message-ID: <1826.c47313384@nixpkgs.nixlore.dev>
In-Reply-To: <1826@nixpkgs.nixlore.dev>
References: <1826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1826#issuecomment-47313384
X-GitHub-Login: chaoflow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is that with `--old-and-unmanagable` removed, scripts are
created for all dependencies and in your case two packages depend on
pytest.

For the time being you could set `ignoreCollision = true`. I'm working
on tests and will take your use case into account.

Peter Simons notifications@github.com writes:

> @chaoflow, the expression
> 
> ```
> python2Wrapper = self.lib.setName "python2-wrapper-${self.python.version}" (self.python27Full.override {
>   python = self.python;
>   extraLibs = with self.pythonPackages; [self.pylint];
>   ignoreCollisions = false;
> });
> ```
> 
> still fails as follows:
> 
> ```
> $ nix-env -p /tmp/python -iA python2Wrapper
> installing `python2-wrapper-2.7.7'
> these derivations will be built:
>   /nix/store/v5v4b416n4vgx86x6mvxycajgf3vf11i-python-2.7.7-wrapper.drv
> building path(s) `/nix/store/nfjc88ak42qnxnah91132flczdf2i4hz-python-2.7.7-wrapper'
> building /nix/store/nfjc88ak42qnxnah91132flczdf2i4hz-python-2.7.7-wrapper
> collision between `/nix/store/0lyps45vhasnfq7w4kqfbg15xhw01h12-python2.7-astroid-1.1.1/bin/.pytest-wrapped' and `/nix/store/5cbfgm0djs3vr8bv81picxqpkq6wlasm-python2.7-logilab-common-0.61.0/bin/.pytest-wrapped' at /nix/store/9z6d76pz8rr7gci2n3igh5dqi7ac5xqj-builder.pl line 72.
> builder for `/nix/store/v5v4b416n4vgx86x6mvxycajgf3vf11i-python-2.7.7-wrapper.drv' failed with exit code 2
> error: build of `/nix/store/v5v4b416n4vgx86x6mvxycajgf3vf11i-python-2.7.7-wrapper.drv' failed
> ```
> 
> I suppose the problem is that `pylint` isn't build like other Python packages?
> 
> ---
> 
> Reply to this email directly or view it on GitHub:
> https://github.com/NixOS/nixpkgs/issues/1826#issuecomment-46750664

## 

Florian Friesdorf flo@chaoflow.net
  GPG FPR: 7A13 5EEE 1421 9FC2 108D  BAAF 38F8 99A3 0C45 F083
Jabber/XMPP: flo@chaoflow.net
IRC: chaoflow on freenode,ircnet,blafasel,OFTC
