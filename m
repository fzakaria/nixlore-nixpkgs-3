From: "kierdavis" <kierdavis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: slim changes session type to "xterm" after an failed login attempt
Date: Tue, 17 Jan 2017 21:38:59 +0000
Message-ID: <21958.c273308279@nixpkgs.nixlore.dev>
In-Reply-To: <21958@nixpkgs.nixlore.dev>
References: <21958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21958#issuecomment-273308279
X-GitHub-Login: kierdavis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The aforementioned issue, #4300, suggests adding

```nix
services.xserver.desktopManager.xterm.enable = false;
```

to `configuration.nix` to work around their problem.

When I tried this, `xterm` was indeed removed from the list of alternative session types I could switch between by pressing F1. However, if I didn't press F1 after failing a login, the session type is still left blank, and attempted to log in like this causes the X server to immediately restart. No error messages are produced in the journal, so presumably its doing something along the lines of running an empty session script, which of course terminates immediately.
