From: "rawtaz" <rawtaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: open-vm-tools: /etc/os-release is too large
Date: Tue, 18 Sep 2018 10:37:13 +0000
Message-ID: <46527.c422343125@nixpkgs.nixlore.dev>
In-Reply-To: <46527@nixpkgs.nixlore.dev>
References: <46527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46527#issuecomment-422343125
X-GitHub-Login: rawtaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse Can you elaborate on how the `lsb_release` tool could solve the problem? AFAICT it just produces output. I assume you mean that if we take this output and put it in an `/etc/lsb-release` file, the problem is solved? But the file in question would still be restricted to the same size limitations as the other files that are scanned, or is there a difference in limitation between this one and other files?

FWIW, same here, not much info from `lsb_release`:
~~~
$ lsb_release -a
LSB Version:	n/a
Distributor ID:	n/a
Description:	NAME=NixOS
Release:	n/a
Codename:	n/a
~~~
