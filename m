From: "a1russell" <a1russell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `cannot coerce a set to a string` error when users.ldap.daemon.enable is false
Date: Mon, 08 Aug 2016 16:51:10 +0000
Message-ID: <11361.c238298229@nixpkgs.nixlore.dev>
In-Reply-To: <11361@nixpkgs.nixlore.dev>
References: <11361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11361#issuecomment-238298229
X-GitHub-Login: a1russell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I suppose there's another thing needed to recreate the bug (`bind.distinguishedName`).

```
    ldap = {
      enable = true;
      server = "";
      base = "";
      daemon.enable = false;
      bind.distinguishedName = "foo@example.com";
    };
```
