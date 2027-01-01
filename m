From: "Liamolucko" <Liamolucko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libftdi1: fix Darwin build
Date: Fri, 01 Jan 2027 05:04:25 +0000
Message-ID: <610027.c8273585800@nixpkgs.nixlore.dev>
In-Reply-To: <610027@nixpkgs.nixlore.dev>
References: <610027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610027#issuecomment-8273585800
X-GitHub-Login: Liamolucko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 610027`
Commit: `e98a86fe1b1e3f19e4933aebb34566196c872d65`

---
### `aarch64-darwin`

  ❌ 8 packages failed to build:

- cynthion (python314Packages.cynthion)
- libsigrok
- libsigrok-sipeed
- pulseview
- python314Packages.sigrok
- python315Packages.sigrok
- sigrok-cli
- smuview

  ✅ 26 packages built:

- arachne-pnr
- avrdude
- bcu
- blackmagic
- flashprog
- flashrom
- fujprog
- glasgow
- go-away
- icestorm
- jtag-remote-server
- libexsid
- libftdi1
- libsidplayfp
- nextpnr
- openfpgaloader
- openocd
- openocd-adi
- openocd-rp2040
- python314Packages.pylibftdi
- python315Packages.pylibftdi
- qmk
- ravedude
- sd-mux-ctrl
- sidplayfp
- tinygo

---

Error logs: `aarch64-darwin`

cynthion
<pre>2027-01-01 04:51:44,488:                  build-gateware:CynthionPlatformRev0D3/analyzer failed with exit code 1
2027-01-01 04:51:44,488:                  build-gateware:CynthionPlatformRev0D3/facedancer failed with exit code 1
2027-01-01 04:51:44,488:                  build-gateware:CynthionPlatformRev0D4/analyzer failed with exit code 1
2027-01-01 04:51:44,488:                  build-gateware:CynthionPlatformRev0D4/facedancer failed with exit code 1
2027-01-01 04:51:44,488:                  build-gateware:CynthionPlatformRev0D5/analyzer failed with exit code 1
2027-01-01 04:51:44,488:                  build-gateware:CynthionPlatformRev0D5/facedancer failed with exit code 1
2027-01-01 04:51:44,488:                  build-gateware:CynthionPlatformRev0D6/analyzer failed with exit code 1
2027-01-01 04:51:44,488:                  build-gateware:CynthionPlatformRev0D6/facedancer failed with exit code 1
2027-01-01 04:51:44,488:                  build-gateware:CynthionPlatformRev0D7/analyzer failed with exit code 1
2027-01-01 04:51:44,488:                  build-gateware:CynthionPlatformRev0D7/facedancer failed with exit code 1
2027-01-01 04:51:44,488:                  build-gateware:CynthionPlatformRev1D0/analyzer failed with exit code 1
2027-01-01 04:51:44,488:                  build-gateware:CynthionPlatformRev1D0/facedancer failed with exit code 1
2027-01-01 04:51:44,488:                  build-gateware:CynthionPlatformRev1D1/analyzer failed with exit code 1
2027-01-01 04:51:44,489:                  build-gateware:CynthionPlatformRev1D1/facedancer failed with exit code 1
2027-01-01 04:51:44,489:                  build-gateware:CynthionPlatformRev1D2/analyzer failed with exit code 1
2027-01-01 04:51:44,489:                  build-gateware:CynthionPlatformRev1D2/facedancer failed with exit code 1
2027-01-01 04:51:44,489:                  build-gateware:CynthionPlatformRev1D3/analyzer failed with exit code 1
2027-01-01 04:51:44,489:                  build-gateware:CynthionPlatformRev1D3/facedancer failed with exit code 1
2027-01-01 04:51:44,489:                  build-gateware:CynthionPlatformRev1D4/analyzer failed with exit code 1
2027-01-01 04:51:44,489:                  build-gateware:CynthionPlatformRev1D4/facedancer failed with exit code 1</pre>

libsigrok
<pre>src/scpi/vxi_clnt.c:233:3: warning: cast from &#x27;int (*)(XDR *, Device_Error *)&#x27; (aka &#x27;int (*)(struct __rpc_xdr *, struct Device_Error *)&#x27;) to &#x27;xdrproc_t&#x27; (aka &#x27;int (*)(struct __rpc_xdr *, void *, unsigned int)&#x27;) converts to incompatible function type [-Wcast-function-type-mismatch]
  233 |                 (xdrproc_t) xdr_Device_Error, (caddr_t) &amp;clnt_res,
      |                 ^~~~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/r2bizi7z4icdkizlm707qkp97q1kjz02-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/rpc/clnt.h:197:52: note: expanded from macro &#x27;clnt_call&#x27;
  197 |         ((*(rh)-&gt;cl_ops-&gt;cl_call)(rh, proc, xargs, argsp, xres, resp, secs))
      |                                                           ^~~~
src/scpi/vxi_clnt.c:248:3: warning: cast from &#x27;int (*)(XDR *, Device_Error *)&#x27; (aka &#x27;int (*)(struct __rpc_xdr *, struct Device_Error *)&#x27;) to &#x27;xdrproc_t&#x27; (aka &#x27;int (*)(struct __rpc_xdr *, void *, unsigned int)&#x27;) converts to incompatible function type [-Wcast-function-type-mismatch]
  248 |                 (xdrproc_t) xdr_Device_Error, (caddr_t) &amp;clnt_res,
      |                 ^~~~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/r2bizi7z4icdkizlm707qkp97q1kjz02-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/rpc/clnt.h:197:52: note: expanded from macro &#x27;clnt_call&#x27;
  197 |         ((*(rh)-&gt;cl_ops-&gt;cl_call)(rh, proc, xargs, argsp, xres, resp, secs))
      |                                                           ^~~~
src/scpi/vxi_clnt.c:262:3: warning: cast from &#x27;int (*)(XDR *, Device_SrqParms *)&#x27; (aka &#x27;int (*)(struct __rpc_xdr *, struct Device_SrqParms *)&#x27;) to &#x27;xdrproc_t&#x27; (aka &#x27;int (*)(struct __rpc_xdr *, void *, unsigned int)&#x27;) converts to incompatible function type [-Wcast-function-type-mismatch]
  262 |                 (xdrproc_t) xdr_Device_SrqParms, (caddr_t) argp,
      |                 ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/r2bizi7z4icdkizlm707qkp97q1kjz02-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/rpc/clnt.h:197:38: note: expanded from macro &#x27;clnt_call&#x27;
  197 |         ((*(rh)-&gt;cl_ops-&gt;cl_call)(rh, proc, xargs, argsp, xres, resp, secs))
      |                                             ^~~~~
32 warnings generated.
make: *** [Makefile:2304: all] Error 2</pre>

libsigrok-sipeed
<pre>src/scpi/vxi_clnt.c:233:3: warning: cast from &#x27;int (*)(XDR *, Device_Error *)&#x27; (aka &#x27;int (*)(struct __rpc_xdr *, struct Device_Error *)&#x27;) to &#x27;xdrproc_t&#x27; (aka &#x27;int (*)(struct __rpc_xdr *, void *, unsigned int)&#x27;) converts to incompatible function type [-Wcast-function-type-mismatch]
  233 |                 (xdrproc_t) xdr_Device_Error, (caddr_t) &amp;clnt_res,
      |                 ^~~~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/r2bizi7z4icdkizlm707qkp97q1kjz02-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/rpc/clnt.h:197:52: note: expanded from macro &#x27;clnt_call&#x27;
  197 |         ((*(rh)-&gt;cl_ops-&gt;cl_call)(rh, proc, xargs, argsp, xres, resp, secs))
      |                                                           ^~~~
src/scpi/vxi_clnt.c:248:3: warning: cast from &#x27;int (*)(XDR *, Device_Error *)&#x27; (aka &#x27;int (*)(struct __rpc_xdr *, struct Device_Error *)&#x27;) to &#x27;xdrproc_t&#x27; (aka &#x27;int (*)(struct __rpc_xdr *, void *, unsigned int)&#x27;) converts to incompatible function type [-Wcast-function-type-mismatch]
  248 |                 (xdrproc_t) xdr_Device_Error, (caddr_t) &amp;clnt_res,
      |                 ^~~~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/r2bizi7z4icdkizlm707qkp97q1kjz02-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/rpc/clnt.h:197:52: note: expanded from macro &#x27;clnt_call&#x27;
  197 |         ((*(rh)-&gt;cl_ops-&gt;cl_call)(rh, proc, xargs, argsp, xres, resp, secs))
      |                                                           ^~~~
src/scpi/vxi_clnt.c:262:3: warning: cast from &#x27;int (*)(XDR *, Device_SrqParms *)&#x27; (aka &#x27;int (*)(struct __rpc_xdr *, struct Device_SrqParms *)&#x27;) to &#x27;xdrproc_t&#x27; (aka &#x27;int (*)(struct __rpc_xdr *, void *, unsigned int)&#x27;) converts to incompatible function type [-Wcast-function-type-mismatch]
  262 |                 (xdrproc_t) xdr_Device_SrqParms, (caddr_t) argp,
      |                 ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/r2bizi7z4icdkizlm707qkp97q1kjz02-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/rpc/clnt.h:197:38: note: expanded from macro &#x27;clnt_call&#x27;
  197 |         ((*(rh)-&gt;cl_ops-&gt;cl_call)(rh, proc, xargs, argsp, xres, resp, secs))
      |                                             ^~~~~
32 warnings generated.
make: *** [Makefile:2317: all] Error 2</pre>

python315Packages.sigrok
<pre>      |                 ^~~~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/r2bizi7z4icdkizlm707qkp97q1kjz02-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/rpc/clnt.h:197:52: note: expanded from macro &#x27;clnt_call&#x27;
  197 |         ((*(rh)-&gt;cl_ops-&gt;cl_call)(rh, proc, xargs, argsp, xres, resp, secs))
      |                                                           ^~~~
src/scpi/vxi_clnt.c:248:3: warning: cast from &#x27;int (*)(XDR *, Device_Error *)&#x27; (aka &#x27;int (*)(struct __rpc_xdr *, struct Device_Error *)&#x27;) to &#x27;xdrproc_t&#x27; (aka &#x27;int (*)(struct __rpc_xdr *, void *, unsigned int)&#x27;) converts to incompatible function type [-Wcast-function-type-mismatch]
  248 |                 (xdrproc_t) xdr_Device_Error, (caddr_t) &amp;clnt_res,
      |                 ^~~~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/r2bizi7z4icdkizlm707qkp97q1kjz02-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/rpc/clnt.h:197:52: note: expanded from macro &#x27;clnt_call&#x27;
  197 |         ((*(rh)-&gt;cl_ops-&gt;cl_call)(rh, proc, xargs, argsp, xres, resp, secs))
      |                                                           ^~~~
src/scpi/vxi_clnt.c:262:3: warning: cast from &#x27;int (*)(XDR *, Device_SrqParms *)&#x27; (aka &#x27;int (*)(struct __rpc_xdr *, struct Device_SrqParms *)&#x27;) to &#x27;xdrproc_t&#x27; (aka &#x27;int (*)(struct __rpc_xdr *, void *, unsigned int)&#x27;) converts to incompatible function type [-Wcast-function-type-mismatch]
  262 |                 (xdrproc_t) xdr_Device_SrqParms, (caddr_t) argp,
      |                 ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/r2bizi7z4icdkizlm707qkp97q1kjz02-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/rpc/clnt.h:197:38: note: expanded from macro &#x27;clnt_call&#x27;
  197 |         ((*(rh)-&gt;cl_ops-&gt;cl_call)(rh, proc, xargs, argsp, xres, resp, secs))
      |                                             ^~~~~
make[1]: *** [Makefile:4325: src/scpi/vxi_xdr.lo] Error 1
make[1]: *** Waiting for unfinished jobs....
32 warnings generated.
make: *** [Makefile:2304: all] Error 2</pre>
