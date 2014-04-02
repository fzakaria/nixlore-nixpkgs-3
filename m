From: "ocharles" <ocharles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Old PostgreSQL installations no longer work
Date: Wed, 02 Apr 2014 10:04:33 +0000
Message-ID: <2097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2097
X-GitHub-Login: ocharles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now that we've renamed the PostgreSQL user to 'postgres', installations that used root no longer work:

```
Apr 02 11:01:44 thor su[32499]: Successful su for postgres by root
Apr 02 11:01:44 thor su[32499]: pam_unix(su:session): session opened for user postgres by (uid=0)
Apr 02 11:01:44 thor postgres[32228]: FATAL:  role "postgres" does not exist
```

This is because we are doing `su -u postgres`, which attempts to connect as the `postgres` user - but old installations don't have a `postgres` user.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/2097
