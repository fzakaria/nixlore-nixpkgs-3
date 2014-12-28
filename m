From: "matejc" <matejc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd-journal-gatewayd: add systemd-journal group
Date: Sun, 28 Dec 2014 22:50:31 +0000
Message-ID: <5486.c68222415@nixpkgs.nixlore.dev>
In-Reply-To: <5486@nixpkgs.nixlore.dev>
References: <5486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5486#issuecomment-68222415
X-GitHub-Login: matejc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just re-tested your theory
1. remove `/var/log/journal` folder
2. remove the third line, so it now looks like this:

```
  z /var/log/journal 2755 root systemd-journal - -
  z /var/log/journal/%m 2755 root systemd-journal - -
```
1. rebuild and reboot
   (all this done to get the cleanest environment)
   and I get the following output:

```
$ ls -lah /var/log/journal/3db2b25a095d40a5afdaa4e550baca33
total 8.1M
drwxr-sr-x+ 2 root systemd-journal 4.0K Dec 28 23:39 .
drwxr-sr-x+ 3 root systemd-journal 4.0K Dec 28 23:39 ..
-rw-r-----+ 1 root root            8.0M Dec 28 23:39 system.journal
```

and the web interface is not working therefore user with group `systemd-journal` can not read journals

The [link](http://lists.freedesktop.org/archives/systemd-devel/2014-April/018720.html) I gave is the other solution, replace `z` with `Z` in second line (making it recursive).. but than everybody can then read the logs because of `2755` and not to mention there are executable flags for logs.
