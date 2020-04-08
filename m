From: "LutzCle" <LutzCle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/jitsi-meet: init
Date: Wed, 08 Apr 2020 07:03:29 +0000
Message-ID: <82920.c610788452@nixpkgs.nixlore.dev>
In-Reply-To: <82920@nixpkgs.nixlore.dev>
References: <82920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82920#issuecomment-610788452
X-GitHub-Login: LutzCle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@betaboon @ArdaXi I tried to replicate your configuration. It works fine up until Jitsi requests the meeting host to log in. However, the login hangs indefinitely.

I noticed that I cannot create users for my domain (let's use `jitsi-meet.example.com` for demonstration) with the command:
```
prosodyctl register <username> jitsi-meet.example.com <password>
```
This command fails with `Error: Account creation/modification not supported.`. Instead, I was able to create accounts with the subdomain `auth.jitsi-meet.example.com`.

Is that the expected way to create accounts, or am I missing something?
