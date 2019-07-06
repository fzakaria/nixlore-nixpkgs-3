From: "gazally" <gazally@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitea: Sandbox the systemd service
Date: Sat, 06 Jul 2019 13:41:57 +0000
Message-ID: <63840.r258589848@nixpkgs.nixlore.dev>
In-Reply-To: <63840@nixpkgs.nixlore.dev>
References: <63840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63840#pullrequestreview-258589848
X-GitHub-Login: gazally
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have you considered adding these? They are from the recommendations in #20816.

```
RestrictAddressFamilies=AF_NETLINK AF_UNIX
SystemCallFilter=~@clock @cpu-emulation @debug @keyring @module @mount @obsolete @raw-io @resources
```
Edit: gitea is probably going to need `AF_INET AF_INET6` in `RestrictAddressFamilies`.
