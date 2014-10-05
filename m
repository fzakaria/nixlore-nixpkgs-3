From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mysql extra configuration settings
Date: Sun, 05 Oct 2014 06:06:25 +0000
Message-ID: <3951.c57927742@nixpkgs.nixlore.dev>
In-Reply-To: <3951@nixpkgs.nixlore.dev>
References: <3951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3951#issuecomment-57927742
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`extraOptions` is a string, this may work:

```
  extraOptions = ''
    character-set-server = utf8mb4;
    collation-server = utf8mb4_unicode_ci;
  '';
```
