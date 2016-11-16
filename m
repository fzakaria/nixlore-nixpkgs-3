From: "ip1981" <ip1981@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskell/mysql: test tries to connect to local mysql
Date: Wed, 16 Nov 2016 17:26:04 +0000
Message-ID: <20478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20478
X-GitHub-Login: ip1981
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
```
Building mysql-0.1.3...
Preprocessing library mysql-0.1.3...
[1 of 3] Compiling Database.MySQL.Base.Types ( dist/build/Database/MySQL/Base/Types.hs, dist/build/Database/MySQL/Base/Types.o )

Database/MySQL/Base/Types.hsc:228:10: warning: [-Wmissing-methods]
    • No explicit implementation for
        either ‘poke’ or ‘pokeElemOff’ or ‘pokeByteOff’
    • In the instance declaration for ‘Storable Field’
[2 of 3] Compiling Database.MySQL.Base.C ( dist/build/Database/MySQL/Base/C.hs, dist/build/Database/MySQL/Base/C.o )
[3 of 3] Compiling Database.MySQL.Base ( Database/MySQL/Base.hs, dist/build/Database/MySQL/Base.o )
Preprocessing test suite 'test' for mysql-0.1.3...
[1 of 1] Compiling Main             ( test/main.hs, dist/build/test/test-tmp/Main.dyn_o )
Linking dist/build/test/test ...
running tests
Running 1 test suites...
Test suite test: RUNNING...
test: ConnectionError {errFunction = "connect", errNumber = 2003, errMessage = "Can't connect to MySQL server on '127.0.0.1' (111 \"Connection refused\")"}
Test suite test: FAIL
Test suite logged to: dist/test/mysql-0.1.3-test.log
0 of 1 test suites (0 of 1 test cases) passed.
```

## Technical details
* Nixpkgs version: 16.09

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20478
