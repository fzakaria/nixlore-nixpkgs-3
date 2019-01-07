From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zfs: not working with hardened kernel 4.20
Date: Mon, 07 Jan 2019 10:51:03 +0000
Message-ID: <53522.c451896516@nixpkgs.nixlore.dev>
In-Reply-To: <53522@nixpkgs.nixlore.dev>
References: <53522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53522#issuecomment-451896516
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remove
```
${optionalString (versionAtLeast version "4.13") ''
  GCC_PLUGIN_RANDSTRUCT y # A port of the PaX randstruct plugin
  GCC_PLUGIN_RANDSTRUCT_PERFORMANCE y
''}
```
zfs worked.
