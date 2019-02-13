From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Would rather not type `pkgs.` for each package I install
Date: Wed, 13 Feb 2019 10:10:44 +0000
Message-ID: <55623.c463139493@nixpkgs.nixlore.dev>
In-Reply-To: <55623@nixpkgs.nixlore.dev>
References: <55623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55623#issuecomment-463139493
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe what you're looking for is [`with`](https://nixos.org/nixos/manual/index.html#module-services-input-methods-ibus), as was pointed out above.

Example:
```
environment.systemPackages = with pkgs; [
  firefox
  thunderbird
  #...
];
```
