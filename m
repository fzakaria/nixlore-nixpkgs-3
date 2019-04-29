From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ibus-table needs gsettings
Date: Mon, 29 Apr 2019 23:52:59 +0000
Message-ID: <56621.c487782727@nixpkgs.nixlore.dev>
In-Reply-To: <56621@nixpkgs.nixlore.dev>
References: <56621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56621#issuecomment-487782727
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```ShellSession
$ cat ~/.cache/ibus-table/debug.log
--- 2019-04-29: 23:51:37 ---
Compatible database /home/jtojnar/.local/share/ibus-table/tables/ipa-x-sampa-user.db found.
Connect to the database /home/jtojnar/.local/share/ibus-table/tables/ipa-x-sampa-user.db.
failed to create engine ipa-x-sampa
Traceback (most recent call last):
  File "/nix/store/ipq8rj2ppbl9x9idxl0saiy8ikh9gvhd-ibus-table-1.9.21/share/ibus-table/engine/factory.py", line 84, in do_create_engine
    self.dbdict[engine_name])
  File "/nix/store/ipq8rj2ppbl9x9idxl0saiy8ikh9gvhd-ibus-table-1.9.21/share/ibus-table/engine/table.py", line 1545, in __init__
    self.db)
  File "/nix/store/ipq8rj2ppbl9x9idxl0saiy8ikh9gvhd-ibus-table-1.9.21/share/ibus-table/engine/table.py", line 358, in __init__
    orientation=self._orientation)
  File "/nix/store/ipq8rj2ppbl9x9idxl0saiy8ikh9gvhd-ibus-table-1.9.21/share/ibus-table/engine/table.py", line 410, in get_new_lookup_table
    round=True)
TypeError: gobject `IBusLookupTable' doesn't support property `page_size'
Traceback (most recent call last):
  File "/nix/store/ipq8rj2ppbl9x9idxl0saiy8ikh9gvhd-ibus-table-1.9.21/share/ibus-table/engine/factory.py", line 84, in do_create_engine
    self.dbdict[engine_name])
  File "/nix/store/ipq8rj2ppbl9x9idxl0saiy8ikh9gvhd-ibus-table-1.9.21/share/ibus-table/engine/table.py", line 1545, in __init__
    self.db)
  File "/nix/store/ipq8rj2ppbl9x9idxl0saiy8ikh9gvhd-ibus-table-1.9.21/share/ibus-table/engine/table.py", line 358, in __init__
    orientation=self._orientation)
  File "/nix/store/ipq8rj2ppbl9x9idxl0saiy8ikh9gvhd-ibus-table-1.9.21/share/ibus-table/engine/table.py", line 410, in get_new_lookup_table
    round=True)
TypeError: gobject `IBusLookupTable' doesn't support property `page_size'

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "/nix/store/ipq8rj2ppbl9x9idxl0saiy8ikh9gvhd-ibus-table-1.9.21/share/ibus-table/engine/factory.py", line 92, in do_create_engine
    raise Exception("Cannot create engine %s" %engine_name)
Exception: Cannot create engine ipa-x-sampa
```
