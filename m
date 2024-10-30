From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd's PermissionsStartOnly is deprecated
Date: Wed, 30 Oct 2024 22:21:21 +0000
Message-ID: <53852.c2448567208@nixpkgs.nixlore.dev>
In-Reply-To: <53852@nixpkgs.nixlore.dev>
References: <53852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53852#issuecomment-2448567208
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Relevant: https://www.phoronix.com/news/systemd-tmpfiles-purge-drama

The fact that something called `tmpfiles` is used to store very important permanent non-temp files is quite confusing.

The syntax is also not great:

```nix
        "d '${cfg.settings.dbDir}' 0700 ${cfg.user} ${cfg.group} - -"
```

Single-letter characters, random minuses, all arguments everything by position ... this is not a good design for readability, understanding, or correctness.
