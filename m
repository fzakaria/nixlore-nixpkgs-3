From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: setting to extend sudo password validity
Date: Tue, 08 May 2018 02:59:07 +0000
Message-ID: <40157.c387269306@nixpkgs.nixlore.dev>
In-Reply-To: <40157@nixpkgs.nixlore.dev>
References: <40157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40157#issuecomment-387269306
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps something like the following:

```nix
  security.sudo.extraConfig = ''
    Defaults        timestamp_timeout=30
  '';
```

See `CONFIGURATION.NIX(5)` and `SUDOERS(5)`.
