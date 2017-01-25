From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/78] Adding setcap-wrapper functionality to Nix
Date: Wed, 25 Jan 2017 23:03:23 +0000
Message-ID: <16654.c275260761@nixpkgs.nixlore.dev>
In-Reply-To: <16654@nixpkgs.nixlore.dev>
References: <16654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16654#issuecomment-275260761
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ixmatus the build fails but it's not super clear to me why. AFAICT we have the correct `buildInputs`:

```
In file included from /nix/store/fg3847kz4s4h71vz05hpyxp4kvs7izqd-permissions-wrapper.c:9:0:
/nix/store/fg3847kz4s4h71vz05hpyxp4kvs7izqd-permissions-wrapper.c: In function 'main':
/nix/store/fg3847kz4s4h71vz05hpyxp4kvs7izqd-permissions-wrapper.c:214:13: warning: implicit declaration of function 'make_caps_ambient' [-Wimplicit-function-declaration]
     assert(!make_caps_ambient(selfPath));
             ^
/nix/store/fg3847kz4s4h71vz05hpyxp4kvs7izqd-permissions-wrapper.c: At top level:
/nix/store/fg3847kz4s4h71vz05hpyxp4kvs7izqd-permissions-wrapper.c:29:15: warning: 'wrapperType' defined but not used [-Wunused-variable]
 static char * wrapperType = "setuid";
               ^
/nix/store/4qkwbyayzvlsmwzj0y6mfw8awjf5fbd0-binutils-2.27/bin/ld: cannot find -lcap-ng
/nix/store/4qkwbyayzvlsmwzj0y6mfw8awjf5fbd0-binutils-2.27/bin/ld: cannot find -lcap
collect2: error: ld returned 1 exit status
builder for ‘/nix/store/m4080gaxj7i8wf48qrzbnwmp9ww7r123-setuid-wrapper.drv’ failed with exit code 1
```
