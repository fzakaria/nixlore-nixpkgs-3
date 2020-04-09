From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Host lookup fails when using wins nss plugin.
Date: Thu, 09 Apr 2020 21:39:50 +0000
Message-ID: <43607.c611765942@nixpkgs.nixlore.dev>
In-Reply-To: <43607@nixpkgs.nixlore.dev>
References: <43607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43607#issuecomment-611765942
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That probably also explains why UIDs/GIDs of files owned by dynamic users are not resolvable:
```
# ls -la
total 0
drwx------  3 root  root   19 Mar 22 06:11 .
drwxr-xr-x 16 root  root  223 Mar 30 14:58 ..
drwxr-xr-x  2 64237 64237  47 Apr  9 19:04 dhcpd
```
(I use a modified dhcpd with `DynamicUser`)
