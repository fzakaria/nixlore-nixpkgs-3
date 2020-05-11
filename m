From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: extraRules is overridden by default value
Date: Mon, 11 May 2020 05:06:36 +0000
Message-ID: <87555.c626471799@nixpkgs.nixlore.dev>
In-Reply-To: <87555@nixpkgs.nixlore.dev>
References: <87555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87555#issuecomment-626471799
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe #87579 should fix your issue.

In the interim, you can use `lib.mkAfter` on your list of `extraRules`, like so:

```nix
{ lib, ... }:
{
  security.sudo.extraRules = lib.mkAfter [
    { groups = [ "asdf" ];
      commands = [ { command = "ALL"; } ];
    }
  ];
}
```
