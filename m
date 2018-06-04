From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fail2ban module configuration: Fatal: can't open lock file /run/xtables.lock: Read-only file system
Date: Mon, 04 Jun 2018 02:13:28 +0000
Message-ID: <41422.c394216174@nixpkgs.nixlore.dev>
In-Reply-To: <41422@nixpkgs.nixlore.dev>
References: <41422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41422#issuecomment-394216174
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Under technical details please add the output of `nix-info -m`.

I also recommend enabling fail2ban debugging which you can do like this:
```
services.fail2ban.daemonConfig = ''
  [Definition]
  loglevel  = DEBUG
  logtarget = SYSLOG
  socket    = /run/fail2ban/fail2ban.sock
  pidfile   = /run/fail2ban/fail2ban.pid
'';
```

This is identical to the default configuration except it changes the logging level to debug. That will allow you to replicate the issue and post a verbose log.

As I understand it, to make fail2ban block SSH logins for a given IP all you need are 5 failed login attempts. If that's the case, you can state that to make your "steps to reproduce" more precise.
