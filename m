From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] extract_url: init at 1.6.2
Date: Sat, 25 Aug 2018 14:17:06 +0000
Message-ID: <45624.c415972273@nixpkgs.nixlore.dev>
In-Reply-To: <45624@nixpkgs.nixlore.dev>
References: <45624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45624#issuecomment-415972273
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe something like:

```
  preInstall = ''
    substituteInPlace Makefile --replace "/usr/bin/install" install
  '';
```
