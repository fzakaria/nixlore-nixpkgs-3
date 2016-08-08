From: "jekor" <jekor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-tmpfiles-setup failes on reiserfs (and probably other filesystems)
Date: Mon, 08 Aug 2016 13:47:14 +0000
Message-ID: <17544.c238242991@nixpkgs.nixlore.dev>
In-Reply-To: <17544@nixpkgs.nixlore.dev>
References: <17544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17544#issuecomment-238242991
X-GitHub-Login: jekor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@joachifm Thanks for the link.

The suggested work-around does not appear to work:

```
# ls -l /etc/tmpfiles.d/journal-nocow.conf
lrwxrwxrwx 1 root root 9 Aug  8 13:39 /etc/tmpfiles.d/journal-nocow.conf -> /dev/null
```

```
[/etc/tmpfiles.d/journal-nocow.conf:1] Unknown modifiers in command 'hostname'
ACL operation on "/var/log/journal" failed: Invalid argument
```
