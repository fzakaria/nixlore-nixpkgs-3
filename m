From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tt-rss service broken with mysql
Date: Tue, 27 Feb 2018 12:24:52 +0000
Message-ID: <35469.c368856966@nixpkgs.nixlore.dev>
In-Reply-To: <35469@nixpkgs.nixlore.dev>
References: <35469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35469#issuecomment-368856966
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The failing command is:

```
echo $(echo 'select count(*) > 0 from information_schema.tables where table_schema = schema()' | /nix/store/fw1zigv2wiai5yxhzlzsnjra11qfq15z-mariadb-10.2.12/bin/mysql -u tt_rss tt_rss)
```

And I think it's run as `tt_rss` user in pre-start phase.
