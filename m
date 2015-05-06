From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gcc49 in staging fails to build: Unable to find a usable ISL.
Date: Wed, 06 May 2015 04:27:38 +0000
Message-ID: <7723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7723
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ping @shlevy @viric @peti

Relevant section of config.log:
```
configure:5894: checking for version 0.10 of ISL
configure:5913: gcc -o conftest -g -O2 -I/nix/store/jvb91vadv979gywgfcmh6ix9yillss4y-isl-0.14/include -I/nix/store/wrwk289fryjq8c42nh5y1fi6lqrjsl16-gmp-5.1.3/include -I/nix/store/v2mq9xlmasb6z1ia3kalwpp0f81g8n4f-mpfr-3.1.2/include -I/nix/store/bnxq7b1nq3mhqc7s2wz3ihpadfly9
6cn-libmpc-1.0.3/include    -L/nix/store/jvb91vadv979gywgfcmh6ix9yillss4y-isl-0.14/lib conftest.c  -lisl >&5
configure:5913: $? = 0
configure:5913: ./conftest
configure:5913: $? = 1
configure: program exited with status 1
configure: failed program was:
| /* confdefs.h */
| #define PACKAGE_NAME ""
| #define PACKAGE_TARNAME ""
| #define PACKAGE_VERSION ""
| #define PACKAGE_STRING ""
| #define PACKAGE_BUGREPORT ""
| #define PACKAGE_URL ""
| #define LT_OBJDIR ".libs/"
| /* end confdefs.h.  */
| #include <isl/version.h>
|    #include <string.h>
| int
| main ()
| {
| if (strncmp (isl_version (), "isl-0.10", strlen ("isl-0.10")) != 0)
|      return 1;
| 
|   ;
|   return 0;
| }
configure:5922: result: no
configure:5942: checking for version 0.11 of ISL
configure:5961: gcc -o conftest -g -O2 -I/nix/store/jvb91vadv979gywgfcmh6ix9yillss4y-isl-0.14/include -I/nix/store/wrwk289fryjq8c42nh5y1fi6lqrjsl16-gmp-5.1.3/include -I/nix/store/v2mq9xlmasb6z1ia3kalwpp0f81g8n4f-mpfr-3.1.2/include -I/nix/store/bnxq7b1nq3mhqc7s2wz3ihpadfly9
6cn-libmpc-1.0.3/include    -L/nix/store/jvb91vadv979gywgfcmh6ix9yillss4y-isl-0.14/lib conftest.c  -lisl >&5
configure:5961: $? = 0
configure:5961: ./conftest
configure:5961: $? = 1
configure: program exited with status 1
configure: failed program was:
| /* confdefs.h */
| #define PACKAGE_NAME ""
| #define PACKAGE_TARNAME ""
| #define PACKAGE_VERSION ""
| #define PACKAGE_STRING ""
| #define PACKAGE_BUGREPORT ""
| #define PACKAGE_URL ""
| #define LT_OBJDIR ".libs/"
| /* end confdefs.h.  */
| #include <isl/version.h>
|    #include <string.h>
| int
| main ()
| {
| if (strncmp (isl_version (), "isl-0.11", strlen ("isl-0.11")) != 0)
|      return 1;
| 
|   ;
|   return 0;
| }
configure:5970: result: no
configure:5990: checking for version 0.12 of ISL
configure:6009: gcc -o conftest -g -O2 -I/nix/store/jvb91vadv979gywgfcmh6ix9yillss4y-isl-0.14/include -I/nix/store/wrwk289fryjq8c42nh5y1fi6lqrjsl16-gmp-5.1.3/include -I/nix/store/v2mq9xlmasb6z1ia3kalwpp0f81g8n4f-mpfr-3.1.2/include -I/nix/store/bnxq7b1nq3mhqc7s2wz3ihpadfly9
6cn-libmpc-1.0.3/include    -L/nix/store/jvb91vadv979gywgfcmh6ix9yillss4y-isl-0.14/lib conftest.c  -lisl >&5
configure:6009: $? = 0
configure:6009: ./conftest
configure:6009: $? = 1
configure: program exited with status 1
configure: failed program was:
| /* confdefs.h */
| #define PACKAGE_NAME ""
| #define PACKAGE_TARNAME ""
| #define PACKAGE_VERSION ""
| #define PACKAGE_STRING ""
| #define PACKAGE_BUGREPORT ""
| #define PACKAGE_URL ""
| #define LT_OBJDIR ".libs/"
| /* end confdefs.h.  */
| #include <isl/version.h>
|    #include <string.h>
| int
| main ()
| {
| if (strncmp (isl_version (), "isl-0.12", strlen ("isl-0.12")) != 0)
|      return 1;
| 
|   ;
|   return 0;
| }
configure:6018: result: no
configure:6054: error: Unable to find a usable ISL.  See config.log for details.
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/7723
