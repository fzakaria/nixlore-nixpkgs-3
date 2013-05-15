From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pinentry: enable qt4
Date: Wed, 15 May 2013 04:08:27 +0000
Message-ID: <534.c17919315@nixpkgs.nixlore.dev>
In-Reply-To: <534@nixpkgs.nixlore.dev>
References: <534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534#issuecomment-17919315
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Presumably qt4 was disabled by default for a reason (probably because it's a large dependency). You can locally override pinentry to have qt4 support with something like this in your `~/.nixpkgs/config.nix`:

```
{
  packageOverrides = p: {
    pinentry = p.pinentry.override { useQt4 = true; };
  };
}
```
