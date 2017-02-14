From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Replacing modules
Date: Tue, 14 Feb 2017 08:19:00 +0000
Message-ID: <22764.c279637464@nixpkgs.nixlore.dev>
In-Reply-To: <22764@nixpkgs.nixlore.dev>
References: <22764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22764#issuecomment-279637464
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Very good to see this! I wished this existed several times in the past.

 Since this mechanism is more general than replacing a module (it really just excludes a module), wouldn't it be better to substitute the name `replaces` with `excludes` or `disables`? Whether you use it for replacing a module is up to the user.

You can then optionally build a very light abstraction on top of this where the replacement is more obvious:
```nix
{
  replaces = [
    { old = <nixpkgs/nixos/modules/services/databases/postgresql.nix>;
      new = ./postgresql.nix;
    }
  ];
}
```
