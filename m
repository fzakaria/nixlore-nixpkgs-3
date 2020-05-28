From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/networking: Add the FQDN and hostname to /etc/hosts
Date: Thu, 28 May 2020 10:14:33 +0000
Message-ID: <76542.c635250542@nixpkgs.nixlore.dev>
In-Reply-To: <76542@nixpkgs.nixlore.dev>
References: <76542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76542#issuecomment-635250542
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's unfortunate. ZSH uses `gethostname` to get the hostname but that command is supposed to return only the hostname/nodename without the domain part, at least on Linux (where it is also limited to 64 bytes).

Unfortunately the [POSIX standard](https://pubs.opengroup.org/onlinepubs/9699919799/) only uses the term "standard host name" (doesn't sound like a FQDN to me, but it isn't really a precise definition either). I don't know if `gethostname` returns the FQDN on some other platforms. ZSH uses also the following fallback implementation (but `nodename` is also only defined as "the name of this node within an implementation-defined communications network"):
```c
/**/
#ifndef HAVE_GETHOSTNAME

/**/
int
gethostname(char *name, size_t namelen)
{
    struct utsname uts;

    uname(&uts);
    if(strlen(uts.nodename) >= namelen) {
	errno = EINVAL;
	return -1;
    }
    strcpy(name, uts.nodename);
    return 0;
}

/**/
#endif
```

On Linux the implementation of ZSH is obviously wrong, but I don't know how other platforms behave here. E.g. Bash doesn't offer an equivalent for `%M` (only `$HOSTNAME`).

As a workaround you could replace `%M` with `$(hostname -f)` or override the relevant parts of `modules/tasks/network-interfaces.nix`.

**Edit:** Bash provides `\H` which behaves like `%M` so it's probably unlikely that upstream will change/fix the behaviour. For Ubuntu there's an [open bug](https://bugs.launchpad.net/ubuntu/+source/bash/+bug/1276796) for the Bash behaviour.
