From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Using postgis & postgresql inside a nix-shell
Date: Thu, 05 Apr 2018 00:48:31 +0000
Message-ID: <38369.c378788842@nixpkgs.nixlore.dev>
In-Reply-To: <38369@nixpkgs.nixlore.dev>
References: <38369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38369#issuecomment-378788842
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok so I found out the problem. Within the nix shell. Postgresql 9.6.6 is being accessed for some reason:

```
> which postgres
/nix/store/2bx59fxqmygincx79k3kk2bxc0ngc0zp-postgresql-9.6.6/bin/postgres
> which pg_receivewal
/nix/store/68zmm91j2sa7pvnmjpjj6x0pk9pwsfdj-postgresql-and-plugins-10.1/bin/pg_receivewal
```

I'm using `postgresql100` now. And all those commands should not be pointing at postgresql 9.6.6. It should be pointing at the custom build environment `postgresql-and-plugins-10.1`.

But I noticed only some commands such as `pg_receivewal` are being symlinked to the current build environment. Doing tab on `pg_` shows most commands as not symlinks (suffixed with `@`).

This is quite confusing. Why are some commands still pointing to 9.6.6 and other commands are pointing to the custom buildenv? I don't even have postgresql installed outside of the nix-shell. What is brining in the 9.6.6 postgresql?

Also I checked that the custom buildenv does in fact have the extension control file.

@FRidh
