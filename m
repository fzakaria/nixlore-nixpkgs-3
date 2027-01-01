From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mtools: 4.0.50 -> 4.0.51
Date: Fri, 01 Jan 2027 00:54:50 +0000
Message-ID: <609565.c8269525237@nixpkgs.nixlore.dev>
In-Reply-To: <609565@nixpkgs.nixlore.dev>
References: <609565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609565#issuecomment-8269525237
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog:
```
v4_0_51
    - keep one byte for the terminator in wchar_to_native
    - Avoid parsing CONF_FILE and SYS_CONF_FILE twice if they
      happen to be the same file
    - free cache->entries when freeing dircache
    - Don't rely on caller to set dn->sentinel to '\0'
    - Fix dos-to-unix translation for illegal month names. Now 0
      will become January, and 13, 14, 15 will become December.
    - Doc changes suggested by the manpage-l10n project
    - use legacy DOS geometry only for 512-byte sectors
    - Report premature end of FAT file chains as a read error
```
nothing security relevant so no need for backporting
