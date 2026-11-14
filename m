From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/binfmt: add relocatable executable support
Date: Sat, 14 Nov 2026 16:17:38 +0000
Message-ID: <587965.c6880498594@nixpkgs.nixlore.dev>
In-Reply-To: <587965@nixpkgs.nixlore.dev>
References: <587965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587965#issuecomment-6880498594
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261114161738.NJPGAL_cw79qMgrV_8UrQX_O76BhgpCa3G4e6cXJRIs@z>

> Just rewriting all the dynamic loader paths does not actually make anything relocatable

Of course, this is opt-in. And "making programs relocatable" is not an unusual thing to do: gnulib's `relocatable-lib` is an example of this.

> enabling userns gets you much of the same results with significantly less complexity.

User namespaces don't work for all applications, as they don't let you maintain users/groups outside of your own uid (and subids)

```console
$ ls -ld /var/lib/{geoclue,fwupd,gnome-remote-desktop}
drwxr-xr-x 7 fwupd-refresh        fwupd-refresh        4096 Nov  9 21:48 /var/lib/fwupd
drwxr-xr-x 3 geoclue              geoclue              4096 Nov  5  2025 /var/lib/geoclue
drwx------ 2 gnome-remote-desktop gnome-remote-desktop 4096 Nov  5  2025 /var/lib/gnome-remote-desktop
$ unshare -U ls -ld /var/lib/{geoclue,fwupd,gnome-remote-desktop}
drwxr-xr-x 7 nobody nogroup 4096 Nov  9 21:48 /var/lib/fwupd
drwxr-xr-x 3 nobody nogroup 4096 Nov  5  2025 /var/lib/geoclue
drwx------ 2 nobody nogroup 4096 Nov  5  2025 /var/lib/gnome-remote-desktop
```
