From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nginx: change log and cache directories
Date: Sat, 25 Apr 2020 13:19:43 +0000
Message-ID: <85862.c619378720@nixpkgs.nixlore.dev>
In-Reply-To: <85862@nixpkgs.nixlore.dev>
References: <85862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85862#issuecomment-619378720
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With this variant
```
    }) ++ [
      ./nix-skip-check-logs-path.patch
    ] ++ optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
```
Error build openresty:
```
error: value is a path while a set was expected, at nixpkgs/pkgs/servers/http/openresty/default.nix:20:29
```
How to fix the error?
