From: "svniemeijer" <svniemeijer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Enable loadable sqlite extensions in Python interpreters in NixOS
Date: Mon, 12 Aug 2019 12:57:29 +0000
Message-ID: <66526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66526
X-GitHub-Login: svniemeijer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Python comes with its own version of sqlite3 but this not [compiled with loadable sqlite extensions enabled](https://docs.python.org/3/library/sqlite3.html#f1). Having an sqlite3 version with loadable extension support is especially important for modules such as mod_spatialite.

For Python2 there was the alternative of using [pysqlite](https://github.com/ghaering/pysqlite), but since this package is not support for Python3, the only known approach for Python3 is to build python with loadable sqlite extensions enabled.

The request is therefore to have the Python interpreters in NixOS build with loadable sqlite extensions enabled.

As is also explained in [this thread](https://groups.google.com/forum/#!msg/spatialite-users/o0jUwMUqx_g/pfZBDTrWAAAJ) most linux distributions apparently already take this approach.

### Steps to reproduce

```
import sqlite3 
conn = sqlite3.connect(':memory:') 
conn.enable_load_extension(True) 
conn.execute("SELECT load_extension('mod_spatialite')") 

# just a stupid test to check if SpatiaLite really works 
for row in conn.execute("SELECT ST_AsText(MakePoint(11.5, 42.5, 4326))"): 
    print(row)
```

Running this python script will give a ```AttributeError: 'sqlite3.Connection' object has no attribute 'enable_load_extension'``` if extensions are not enabled.

If extensions are enabled you will either get the response ```('POINT(11.5 42.5)',)``` if mod_spatialite is available, or an 'image not found' ```sqlite3.OperationalError``` otherwise.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/66526
