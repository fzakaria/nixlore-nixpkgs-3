From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Cleanup PostgreSQL for state version 17.09
Date: Fri, 19 May 2017 02:14:34 +0000
Message-ID: <25753.c302590323@nixpkgs.nixlore.dev>
In-Reply-To: <25753@nixpkgs.nixlore.dev>
References: <25753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25753#issuecomment-302590323
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

+1 on this change.

What about having the following change as well?

```nix
{
  dataDir = mkOption {
    default = 
      if versionAtLeast config.system.stateVersion "17.09" 
      then "/var/db/postgresql/${config.services.postgresql.package.psqlSchema}"
      else "/var/db/postgresql";
  };
}
```

Including the schema version (like "9.6") in the `dataDir` has the advantage that it's easier running multiple different versions of postgresql side by side. More importantly it makes running [pg_upgrade](https://www.postgresql.org/docs/current/static/pgupgrade.html) easier.

Ubuntu, Debian and Gentoo do this as well.
