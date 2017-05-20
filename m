From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No man page for pg_dump
Date: Sat, 20 May 2017 03:53:55 +0000
Message-ID: <25928.c302848611@nixpkgs.nixlore.dev>
In-Reply-To: <25928@nixpkgs.nixlore.dev>
References: <25928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25928#issuecomment-302848611
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To get `pg_dump` and friends you can install the `postgresql` package; along with the `service.postgresql` you already have; `service.postgresql` uses `postgresql`.

As for the man page, there is a derivation for it (*[hash]-postgresql-x.y.x-doc*) but I don't know why `man` doesn't see it.

```
find /nix/store/x66g4f8v3vm1l5wd2gz6bj56w2h2vr3c-postgresql-9.6.2-doc/share/ -name pg_dump*
/nix/store/x66g4f8v3vm1l5wd2gz6bj56w2h2vr3c-postgresql-9.6.2-doc/share/man/man1/pg_dump.1.gz
/nix/store/x66g4f8v3vm1l5wd2gz6bj56w2h2vr3c-postgresql-9.6.2-doc/share/man/man1/pg_dumpall.1.gz
```
