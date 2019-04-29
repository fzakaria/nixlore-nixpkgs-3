From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ibus-table needs gsettings
Date: Mon, 29 Apr 2019 23:42:13 +0000
Message-ID: <56621.c487780769@nixpkgs.nixlore.dev>
In-Reply-To: <56621@nixpkgs.nixlore.dev>
References: <56621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56621#issuecomment-487780769
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm your observations in https://github.com/NixOS/nixpkgs/issues/56621#issuecomment-485086623

Maybe this could be the culprit:
```ShellSession
$ cat ~/.cache/ibus-table/setup-debug.log 
--- 2019-04-29: 23:35:41 ---
Cannot open database file /usr/share/ibus-table/tables/ipa-x-sampa.db
Traceback (most recent call last):
  File "/nix/store/361kyblf3b0pgrvj56w0i15vjajql123-ibus-table-1.9.21/share/ibus-table/setup/../engine/tabsqlitedb.py", line 158, in __init__
    self.db.execute('PRAGMA encoding = "UTF-8";')
AttributeError: 'TabSqliteDb' object has no attribute 'db'
Error while initializing database.
Traceback (most recent call last):
  File "main.py", line 570, in <module>
    main()
  File "main.py", line 563, in main
    PreferencesDialog().run()
  File "main.py", line 554, in run
    self.get_default_options_from_database()
  File "main.py", line 196, in get_default_options_from_database
    create_database=False)
  File "/nix/store/361kyblf3b0pgrvj56w0i15vjajql123-ibus-table-1.9.21/share/ibus-table/setup/../engine/tabsqlitedb.py", line 171, in __init__
    self.db.executescript(
AttributeError: 'TabSqliteDb' object has no attribute 'db'
```
