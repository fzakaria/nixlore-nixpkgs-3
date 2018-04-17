From: "coreyoconnor" <coreyoconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibc 2.27 breaks locale support
Date: Tue, 17 Apr 2018 19:49:09 +0000
Message-ID: <38991.c382119056@nixpkgs.nixlore.dev>
In-Reply-To: <38991@nixpkgs.nixlore.dev>
References: <38991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38991#issuecomment-382119056
X-GitHub-Login: coreyoconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Trying to work this through. Adding my observations.

I have a machine using 2.27. When connecting via `mosh` the errors in the bug report are printed. I can reproduce that part.

> If you have LOCALE_ARCHIVE pointing to a pre-2.27 archive, you get this issue

When ssh'ing to a machine using 2.27 I see:

```
[coconnor@grr:~]$ echo $LOCALE_ARCHIVE
/run/current-system/sw/lib/locale/locale-archive

[coconnor@grr:~]$ file -d /run/current-system/sw/lib/locale
/run/current-system/sw/lib/locale: symbolic link to /nix/store/8kw71xqs5bz6s68dylv6y13082zn0023-glibc-locales-2.27/lib/locale
```

Which, in that case, has a `LOCALE_ARCHIVE` not pointing to pre-2.27.

Does `mosh` reference a different `LOCALE_ARCHIVE` than the ssh session? Why is there different behavior here?

Figuring it might be perl specific I tried

```
[coconnor@grr:~]$ perl
print "hmm..."
hmm...
```

I also recall seeing messages during a `nixos-rebuild` of a system related to locale but don't have them on hand.
