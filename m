From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] waterfox: init at 6.7.11
Date: Thu, 01 Jan 2026 18:36:15 +0000
Message-ID: <475318.c3703982591@nixpkgs.nixlore.dev>
In-Reply-To: <475318@nixpkgs.nixlore.dev>
References: <475318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475318#issuecomment-3703982591
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260101183615.i-acYowtRc0yyQwNkIDR-0jX_7fgAEktZDvvMwL-oIA@z>

I'm not really sure if it's still preferred to add the `waterfox` package to `all-packages.nix` or if I should create a package under `pkgs/by-name` with the same logic.
```nix
{
  waterfox-unwrapped,
  wrapFirefox,
}:
wrapFirefox waterfox-unwrapped { }
```
