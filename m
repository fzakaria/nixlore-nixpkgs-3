From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plugin specification for postgres service
Date: Sat, 10 Dec 2016 13:59:55 +0000
Message-ID: <21042.c266210519@nixpkgs.nixlore.dev>
In-Reply-To: <21042@nixpkgs.nixlore.dev>
References: <21042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21042#issuecomment-266210519
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You see, the actual intent is like this:
```
      services.postgresql = {
        enable = true;
        package = pkgs.postgresql95;
        extraPlugins = [ (pkgs.pg_repack.override { postgresql = config.services.postgresql.package; }) ];
      };
```
so the actual override depends on NixOS option. I don't know if it makes sense to bind plugin with incompatible postgresql version, but my guess is it may be fatal.
