From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: TimescaleDB-0.9.1 fails on NixOS 17.09 with PostgreSQL10
Date: Thu, 05 Apr 2018 14:54:31 +0000
Message-ID: <38469.c378964736@nixpkgs.nixlore.dev>
In-Reply-To: <38469@nixpkgs.nixlore.dev>
References: <38469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38469#issuecomment-378964736
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

untested fix:
```diff
nixpkgs.config.packageOverrides = with pkgs; {
-  timescaledb = callPackage <nixpkgs/timescaledb.nix>;
+  timescaledb = callPackage <nixpkgs/timescaledb.nix> {};
};

```
