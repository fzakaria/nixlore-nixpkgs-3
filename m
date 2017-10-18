From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Update vdirsyncer (+ one dep), khard
Date: Wed, 18 Oct 2017 09:01:46 +0000
Message-ID: <29107.c337513761@nixpkgs.nixlore.dev>
In-Reply-To: <29107@nixpkgs.nixlore.dev>
References: <29107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29107#issuecomment-337513761
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking forward to this one
The failures on darwin are locale related. Not sure how it works there, the locale seems missing
```
nix/store/ab2iwb8ks5day43sw0580hdf54nfa4pv-bash-4.4-p12/bin/bash: warning: setlocale: LC_ALL: cannot change locale (en_US.utf8): No such file or directory

============================= test session starts ==============================

platform darwin -- Python 3.6.2, pytest-3.2.1, py-1.4.34, pluggy-0.4.0

rootdir: /private/tmp/nix-build-vdirsyncer-0.16.3.drv-0/vdirsyncer-0.16.3, inifile: setup.cfg

plugins: hypothesis-3.11.1, localserver-0.3.7, subtesthack-0.1.1

collected 486 items

tests/storage/test_filesystem.py ..............................................sss......ss.......

tests/storage/test_http.py .....

tests/storage/test_http_with_singlefile.py ......................................sssssss....sssss.ss

tests/storage/test_memory.py ......................................sssssss....sss...ss

tests/storage/test_singlefile.py ....................................................ss.ss

tests/storage/dav/test_caldav.py ssssssssssssssssssssssssssssssssssssssssssssssssssssss

tests/storage/dav/test_carddav.py ssssssssssssssssssssssssss

tests/storage/dav/test_main.py .................................

tests/system/cli/test_config.py .........

tests/system/cli/test_discover.py FFFFF

tests/system/cli/test_fetchparams.py F

tests/system/cli/test_repair.py FFFFF

tests/system/cli/test_sync.py FFFFFFFFsFFFFFFFFFFF

tests/system/cli/test_utils.py ..

tests/system/utils/test_main.py .....

tests/unit/test_exceptions.py .

tests/unit/test_metasync.py .........

tests/unit/test_repair.py ..........

tests/unit/cli/test_config.py .

tests/unit/cli/test_discover.py ......

tests/unit/cli/test_fetchparams.py .........

tests/unit/sync/test_status.py .

tests/unit/sync/test_sync.py ...............................

tests/unit/utils/test_vobject.py ..................

=================================== FAILURES ===================================

____________________________ test_discover_command _____________________________

tests/system/cli/test_discover.py:38: in test_discover_command

    assert not result.exception

E   assert not FileNotFoundError(2, "No such file or directory: 'locale'")

E    +  where FileNotFoundError(2, "No such file or directory: 'locale'") = <Result FileNotFoundError(2, "No such file or directory: 'locale'")>.exception

___________________ test_discover_different_collection_names ___________________

tests/system/cli/test_discover.py:91: in test_discover_different_collection_names

    assert not result.exception

E   assert not FileNotFoundError(2, "No such file or directory: 'locale'")

E    +  where FileNotFoundError(2, "No such file or directory: 'locale'") = <Result FileNotFoundError(2, "No such file or directory: 'locale'")>.exception

__________________________ test_discover_direct_path ___________________________

tests/system/cli/test_discover.py:134: in test_discover_direct_path

    assert not result.exception

E   assert not FileNotFoundError(2, "No such file or directory: 'locale'")

E    +  where FileNotFoundError(2, "No such file or directory: 'locale'") = <Result FileNotFoundError(2, "No such file or directory: 'locale'")>.exception

__________________ test_null_collection_with_named_collection __________________

tests/system/cli/test_discover.py:161: in test_null_collection_with_named_collection

    assert not result.exception

E   assert not FileNotFoundError(2, "No such file or directory: 'locale'")

E    +  where FileNotFoundError(2, "No such file or directory: 'locale'") = <Result FileNotFoundError(2, "No such file or directory: 'locale'")>.exception
```
