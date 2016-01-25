From: "otwieracz" <otwieracz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Postfix broken in https://nixos.org/channels/nixos-unstable
Date: Mon, 25 Jan 2016 08:28:04 +0000
Message-ID: <12605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12605
X-GitHub-Login: otwieracz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`sendmail` does not have permissions to access `/etc/postfix/main.cf`:

```
[otwieracz@odyssey:~]$ sendmail
sendmail: fatal: open /etc/postfix/main.cf: Permission denied
```

```
[otwieracz@odyssey:~]$ ls -la /etc/postfix 
lrwxrwxrwx 1 root root 19 Jan 25 08:49 /etc/postfix -> /etc/static/postfix

[otwieracz@odyssey:~]$ ls -la /etc/static/postfix
lrwxrwxrwx 1 root nixbld 21 Jan  1  1970 /etc/static/postfix -> /var/lib/postfix/conf

[otwieracz@odyssey:~]$ ls -la /var/lib/
...
drwx------  5 postfix postfix  7 Jan 24 19:07 postfix
...

[otwieracz@odyssey:~]$ ls -la /var/lib/postfix/
ls: cannot open directory /var/lib/postfix/: Permission denied
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12605
