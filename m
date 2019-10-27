From: "alexeymuranov" <alexeymuranov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: solaar: permissions error
Date: Sun, 27 Oct 2019 12:23:29 +0000
Message-ID: <52651.c546689444@nixpkgs.nixlore.dev>
In-Reply-To: <52651@nixpkgs.nixlore.dev>
References: <52651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52651#issuecomment-546689444
X-GitHub-Login: alexeymuranov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem was solved on NixOS 19.09 by configuring
```nix
{ # ...
  hardware.logitech.enable = true;
  hardware.logitech.enableGraphical = true; # for solaar to be included
}
```
thanks @ysndr.

This issue can either be closed or marked as a documentation issue IMO.
