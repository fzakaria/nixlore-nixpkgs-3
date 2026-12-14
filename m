From: "Eschguy" <Eschguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pocket-id: 2.19.3 -> 3.2.0
Date: Mon, 14 Dec 2026 17:51:36 +0000
Message-ID: <600960.c7708540283@nixpkgs.nixlore.dev>
In-Reply-To: <600960@nixpkgs.nixlore.dev>
References: <600960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600960#issuecomment-7708540283
X-GitHub-Login: Eschguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214175136.-NawtIF5YwqliMU6ggtOEZbCpImYvMPLseaYkcNOxkw@z>

> ❌ 1 package failed to build:
>
>     * pocket-id.tests.pocket-id
```
machineSqlite # qemu-system-x86_64: terminating on signal 15 from pid 45 (/nix/store/phzh0ymkfypfmmcgcdmj6rhd73iypiax-python3-3.14.10/bin/python3.14)
machineSqlite # [2026-12-14T17:42:18Z INFO  virtiofsd] Client disconnected, shutting down
machineSqlite # [2026-12-14T17:42:18Z INFO  virtiofsd] Client disconnected, shutting down
machineSqlite # [2026-12-14T17:42:18Z INFO  virtiofsd] Client disconnected, shutting down
[7.54s] (finished: cleanup, in 0.05 seconds)
Traceback (most recent call last):
  File "/nix/store/drcmvvdmym85fp5s07x21rca7kwdbg4q-nixos-test-driver-1.1/bin/.nixos-test-driver-wrapped", line 9, in <module>
    sys.exit(main())
             ~~~~^^
  File "/nix/store/drcmvvdmym85fp5s07x21rca7kwdbg4q-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/__init__.py", line 196, in main
    driver.run_tests()
    ~~~~~~~~~~~~~~~~^^
  File "/nix/store/drcmvvdmym85fp5s07x21rca7kwdbg4q-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/driver.py", line 466, in run_tests
    self.test_script()
    ~~~~~~~~~~~~~~~~^^
  File "/nix/store/drcmvvdmym85fp5s07x21rca7kwdbg4q-nixos-test-driver-1.1/lib/python3.14/site-packages/test_driver/driver.py", line 424, in test_script
    exec(self.tests, symbols, None)
    ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "<string>", line 5, in <module>
AssertionError
```
@gepbird @ymstnt Would you be able to look at the test to see why it's failing?
