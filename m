From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS doesn't support getting hostname from DHCP server
Date: Tue, 03 Dec 2019 11:54:58 +0000
Message-ID: <74847.c561135217@nixpkgs.nixlore.dev>
In-Reply-To: <74847@nixpkgs.nixlore.dev>
References: <74847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74847#issuecomment-561135217
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps we can update that patch to allow setting the _transient_ hostname only?

Simpler reproduce steps:

```
$ hostnamectl --transient set-hostname foobar
Could not set property: Changing system settings via systemd is not supported on NixOS.
```
