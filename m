From: "Qubasa" <Qubasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: netdata temperature plugin broken
Date: Wed, 10 Apr 2019 22:34:56 +0000
Message-ID: <59287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59287
X-GitHub-Login: Qubasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The temperature plugin is broken called: sensors
The reason is located in the first few lines of 

> libexec/netdata/python.d/python_modules/third_party/lm_sensors.py

to be exact here:

```from ctypes import *
import ctypes.util

_libc = cdll.LoadLibrary(ctypes.util.find_library("c"))
_libc.free.argtypes = [c_void_p]
_hdl = cdll.LoadLibrary(ctypes.util.find_library("sensors"))
```

It searches for the libc library and the sensors c library with ctypes which doesn't succeed.
The fix is to define an environment variable in the service called LD_LIBRARY_PATH that points to the needed library directories. For more information look here:
https://docs.python.org/3.7/library/ctypes.html#finding-shared-libraries

## Possible solution
Not tested but this could resolve the problem:
```
serviceConfig = {
Environment="LD_LIBRARY_PATH=${pkgs.lm_sensors}/lib:${pkgs.libgcc}/lib:$LD_LIBRARY_PATH";

};

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/59287
