From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ntpd: Add patch to allow getpid syscall in seccomp filter.
Date: Sun, 02 Apr 2017 21:17:48 +0000
Message-ID: <24573.c291015819@nixpkgs.nixlore.dev>
In-Reply-To: <24573@nixpkgs.nixlore.dev>
References: <24573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24573#issuecomment-291015819
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This would be the alternative, we could set a blacklist like this within the service unit

```
SystemCallFilter=~@cpu-emulation @debug @keyring @module @mount @obsolete @raw-io
```
