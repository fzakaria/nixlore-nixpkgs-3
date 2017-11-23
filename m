From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdbgui: init at 0.9.0.1
Date: Thu, 23 Nov 2017 06:54:59 +0000
Message-ID: <31959.c346542213@nixpkgs.nixlore.dev>
In-Reply-To: <31959@nixpkgs.nixlore.dev>
References: <31959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31959#issuecomment-346542213
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cool!

It doesn't build for me (test phase fails):

```
$ nix-build -A gdbgui
...
wrapping `/nix/store/didsnhp5ixi1a9gqg6a588zv0gpqa0jr-gdbgui-0.9.0.1/bin/.gdbgui-wrapped'...
running install tests
running test
error: protocol not found
builder for ‘/nix/store/0rh11mh4lk772xs67k7x0y8f2xfwgqs2-gdbgui-0.9.0.1.drv’ failed with exit code 1
error: build of ‘/nix/store/0rh11mh4lk772xs67k7x0y8f2xfwgqs2-gdbgui-0.9.0.1.drv’ failed
```

Can you try with "nix.useSandbox = true" and see if you get the same issue? Looks like the tests does something that is unavailable in Nix sandboxes.
