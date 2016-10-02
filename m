From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibc: getaddrinfo only returns ipv4 address for localhost even if ipv6 is enabled
Date: Sun, 02 Oct 2016 08:51:53 +0000
Message-ID: <19148.c250960962@nixpkgs.nixlore.dev>
In-Reply-To: <19148@nixpkgs.nixlore.dev>
References: <19148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19148#issuecomment-250960962
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Ubuntu 14.04.4 LTS, compiling your code with nix's gcc:

```
$ ./tests/localhost localhost
IPv6 address: ::1
IPv4 address: 127.0.0.1
```

The machine has those entries in `/etc/hosts` file.
(I compiled with gcc from the latest unstable channel, as your nixpkgs version seems to be unreachable from official branches.)
