From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: man: can't open the manpath configuration file /etc/man_db.conf
Date: Tue, 05 Jan 2016 10:30:32 +0000
Message-ID: <12097.c168966250@nixpkgs.nixlore.dev>
In-Reply-To: <12097@nixpkgs.nixlore.dev>
References: <12097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12097#issuecomment-168966250
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I had managed to install "man-db" in my user profile:

```
$ which man
/home/bfo/.nix-profile/bin/man
$ ls -l /home/bfo/.nix-profile/bin/man
lrwxrwxrwx 1 root nixbld 64 jan.   1  1970 /home/bfo/.nix-profile/bin/man -> /nix/store/sgnvd4fjd6qzqzzdaz0rv3lp668gdkx9-man-db-2.7.2/bin/man
```

Removing man-db from my user profile and I get a working "man":

```
$ which man 
/run/current-system/sw/bin/man
$ ls -l /run/current-system/sw/bin/man
lrwxrwxrwx 1 root nixbld 60 jan.   1  1970 /run/current-system/sw/bin/man -> /nix/store/x98k266302hffckm1z6xm84z3drdwnig-man-1.6g/bin/man
$ man
What manual page do you want?
```

Papercuts...
