From: "yurrriq" <yurrriq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mysql.initialScript appears to be broken
Date: Tue, 09 Jan 2018 18:34:16 +0000
Message-ID: <5227.c356373593@nixpkgs.nixlore.dev>
In-Reply-To: <5227@nixpkgs.nixlore.dev>
References: <5227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5227#issuecomment-356373593
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks. ShellCheck is great, but doesn't apply here. Imagine I have a config like this:

```nix
{
  dataDir = "/var/db/mysql";
  initialDatabases = [
    {
      name = "`some-db`";
    }
  ];
}
```

With the current mysql service, it tries to run the following script (not mine):

```bash
! test -e "${cfg.dataDir}/${database.name}"
```

which expands to the following in this case

```bash
! test -e "/var/db/mysql/`some-db`"
```

wherein `` /var/db/mysql/`some-db` `` ought to be `/var/db/mysql/some-db` instead.

Without the backticks in my `database.name`, the sql script in the mysql module fails, due to the hyphen.

Does that help clarify?
