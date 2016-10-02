From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibc: getaddrinfo only returns ipv4 address for localhost even if ipv6 is enabled
Date: Sun, 02 Oct 2016 21:27:33 +0000
Message-ID: <19148.c250997270@nixpkgs.nixlore.dev>
In-Reply-To: <19148@nixpkgs.nixlore.dev>
References: <19148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19148#issuecomment-250997270
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found the issue: The difference is in the file `/etc/host.conf`. On archlinux, this file contains the following line:

```
multi on
```

NixOS doesn't use a non-default `/etc/host.conf`, so `multi` is set to its default value, which is off.

From `man host.conf`:

```
multi  Valid values are on and off.  If set to on, the resolver library will return all valid addresses for a
       host that appears in the /etc/hosts file, instead of only the first.  This is off by  default,  as  it
       may cause a substantial performance loss at sites with large hosts files.
```
