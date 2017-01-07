From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] exim: corrected implementation of services.exim.config
Date: Sat, 07 Jan 2017 11:57:21 +0000
Message-ID: <21727.c271079440@nixpkgs.nixlore.dev>
In-Reply-To: <21727@nixpkgs.nixlore.dev>
References: <21727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21727#issuecomment-271079440
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@redvers you can achieve the same effect by using:

```
services.exim.config = ''
  .include /path/to/configuration
'';
```

or 

```
services.exim.config = ''
  .include ${/etc/nixos/exim.conf}
'';
```

if you want rollback support for your configuration (the path will be copied to `/nix/store` in this case).
