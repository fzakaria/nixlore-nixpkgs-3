From: "srid" <srid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GPG: No pinentry
Date: Thu, 26 Nov 2020 17:31:18 +0000
Message-ID: <35464.c734417843@nixpkgs.nixlore.dev>
In-Reply-To: <35464@nixpkgs.nixlore.dev>
References: <35464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35464#issuecomment-734417843
X-GitHub-Login: srid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rnhmjoj Here's my Nix config: https://github.com/srid/nix-config/commit/02b77250447c9acfd88a0b104e862203945dee6c

You can see it has `programs.gnupg.agent` enabled. And I can start it with `systemctl --user start gpg-agent`, which runs the agent with the appropriate pinentry:

```
$ ps -ef  | grep gpg
srid     11459  2099  0 12:25 ?        00:00:00 /nix/store/jy6afw1bkmrmc68jb13asvhzhxy47w4w-gnupg-2.2.23/bin/gpg-agent --supervised --pinentry-program /nix/store/nr7sh8crr6z3rb88s30ykdz1wkw1iqmw-pinentry-1.1.0-curses/bin/pinentry
srid     11470  7942  0 12:26 pts/4    00:00:00 grep gpg
```

**However**, running gpg elsewhere somehow replaces this process with something else?

```
$ gpg-connect-agent
gpg-connect-agent: no running gpg-agent - starting '/nix/store/jy6afw1bkmrmc68jb13as
gpg-connect-agent: waiting for the agent to come up ... (5s)
gpg-connect-agent: connection to agent established

[srid@bebe:~]$ ps -ef | grep gpg
srid     11946     1  0 12:27 ?        00:00:00 gpg-agent --homedir /home/srid/.gnupg --use-standard-socket --daemon
srid     12205 11681  0 12:29 pts/5    00:00:00 grep gpg
```

> > Is gpg-agent entirely broken in nixpkgs?

> No

What could be wrong in my configuration?
