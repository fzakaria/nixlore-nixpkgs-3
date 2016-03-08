From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mutableUsers = false, but users can still set their passwords
Date: Tue, 08 Mar 2016 15:11:02 +0000
Message-ID: <5459.c193818050@nixpkgs.nixlore.dev>
In-Reply-To: <5459@nixpkgs.nixlore.dev>
References: <5459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5459#issuecomment-193818050
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I “solved” it by:

``` nix
rec {
  home = …;
  passwordFile = "${home}/.config/passwd";
}
```

This enables changing the password on the next switch. The file contains a password hashed by `mkpasswd(1)`.
