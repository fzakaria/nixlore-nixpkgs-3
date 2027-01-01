From: "Liamolucko" <Liamolucko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libftdi1: fix Darwin build
Date: Fri, 01 Jan 2027 03:11:00 +0000
Message-ID: <610027.c8271820983@nixpkgs.nixlore.dev>
In-Reply-To: <610027@nixpkgs.nixlore.dev>
References: <610027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610027#issuecomment-8271820983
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

  ❌ 17 packages failed to build:

- blackmagic
- cynthion (python314Packages.cynthion)
- glasgow
- go-away
- libsidplayfp
- libsigrok
- libsigrok-sipeed
- nextpnr
- pulseview
- python314Packages.sigrok
- python315Packages.sigrok
- qmk
- ravedude
- sidplayfp
- sigrok-cli
- smuview
- tinygo

  ✅ 17 packages built:

- arachne-pnr
- avrdude
- bcu
- flashprog
- flashrom
- fujprog
- icestorm
- jtag-remote-server
- libexsid
- libftdi1
- openfpgaloader
- openocd
- openocd-adi
- openocd-rp2040
- python314Packages.pylibftdi
- python315Packages.pylibftdi
- sd-mux-ctrl

---

Error logs: `aarch64-darwin`

libsidplayfp
<pre>mktemp: failed to create file via template &#x27;/nix/var/nix/b/68nys3vsrdc9whyci0dbx5za5x/cc-params.XXXXXX&#x27;: No space left on device
mktemp: failed to create file via template &#x27;/nix/var/nix/b/68nys3vsrdc9whyci0dbx5za5x/cc-params.XXXXXX&#x27;: No space left on device
make[2]: *** [Makefile:1791: src/sidplayfp/libsidplayfp_la-SidInfo.lo] Error 1
make[2]: *** Waiting for unfinished jobs....
make[2]: *** [Makefile:1784: src/sidplayfp/libsidplayfp_la-SidConfig.lo] Error 1
libtool: compile:  clang++ -std=c++23 -DHAVE_CONFIG_H -I. -I./src -I ./src/builders/residfp-builder -I ./src -I ./src/sidtune -I ./src -DNDEBUG -g -O2 -fvisibility=hidden -fvisibility-inlines-hidden -c src/sidplayfp/sidplayfp.cpp  -fno-common -DPIC -o src/sidplayfp/.libs/libsidplayfp_la-sidplayfp.o
mktemp: failed to create file via template &#x27;/nix/var/nix/b/68nys3vsrdc9whyci0dbx5za5x/cc-params.XXXXXX&#x27;: No space left on device
libtool: compile:  clang++ -std=c++23 -DHAVE_CONFIG_H -I. -I./src -I ./src/builders/residfp-builder -I ./src -I ./src/sidtune -I ./src -DNDEBUG -g -O2 -fvisibility=hidden -fvisibility-inlines-hidden -c src/sidplayfp/SidTune.cpp  -fno-common -DPIC -o src/sidplayfp/.libs/libsidplayfp_la-SidTune.o
mktemp: failed to create file via template &#x27;/nix/var/nix/b/68nys3vsrdc9whyci0dbx5za5x/cc-params.XXXXXX&#x27;: No space left on device
make[2]: *** [Makefile:1770: src/sidplayfp/libsidplayfp_la-sidplayfp.lo] Error 1
libtool: compile:  clang++ -std=c++23 -DHAVE_CONFIG_H -I. -I./src -I ./src/builders/residfp-builder -I ./src -I ./src/sidtune -I ./src -DNDEBUG -g -O2 -fvisibility=hidden -fvisibility-inlines-hidden -c src/sidplayfp/sidbuilder.cpp  -fno-common -DPIC -o src/sidplayfp/.libs/libsidplayfp_la-sidbuilder.o
error: unable to open output file &#x27;src/c64/CIA/.libs/libsidplayfp_la-tod.o&#x27;: &#x27;No space left on device&#x27;
1 error generated.
libtool: compile:  clang++ -std=c++23 -DHAVE_CONFIG_H -I. -I./src -I ./src/builders/residfp-builder -I ./src -I ./src/sidtune -I ./src -DNDEBUG -g -O2 -fvisibility=hidden -fvisibility-inlines-hidden -c src/sidplayfp/SidTuneInfo.cpp  -fno-common -DPIC -o src/sidplayfp/.libs/libsidplayfp_la-SidTuneInfo.o
make[2]: *** [Makefile:1798: src/sidplayfp/libsidplayfp_la-SidTune.lo] Error 1
mktemp: failed to create file via template &#x27;/nix/var/nix/b/68nys3vsrdc9whyci0dbx5za5x/cc-params.XXXXXX&#x27;: No space left on device
make[2]: *** [Makefile:1777: src/sidplayfp/libsidplayfp_la-sidbuilder.lo] Error 1
mktemp: failed to create file via template &#x27;/nix/var/nix/b/68nys3vsrdc9whyci0dbx5za5x/cc-params.XXXXXX&#x27;: No space left on device
make[2]: *** [Makefile:1805: src/sidplayfp/libsidplayfp_la-SidTuneInfo.lo] Error 1
make[2]: *** [Makefile:1763: src/c64/CIA/libsidplayfp_la-tod.lo] Error 1</pre>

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

nextpnr
<pre>  File &quot;/nix/var/nix/b/2h8czspyf7ii7zgvcicqyp0fs9/source/ecp5/trellis_import.py&quot;, line 709, in &lt;module&gt;
    main()
    ~~~~^^
  File &quot;/nix/var/nix/b/2h8czspyf7ii7zgvcicqyp0fs9/source/ecp5/trellis_import.py&quot;, line 704, in main
    bba = write_database(args.device, chip, ddrg, &quot;le&quot;)
  File &quot;/nix/var/nix/b/2h8czspyf7ii7zgvcicqyp0fs9/source/ecp5/trellis_import.py&quot;, line 526, in write_database
    bba.r_slice(&quot;loc%d_wire%d_downpips&quot; % (idx, wire_idx) if len(wire.arcsDownhill) &gt; 0 else None, len(wire.arcsDownhill), &quot;pips_downhill&quot;)
    ~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/var/nix/b/2h8czspyf7ii7zgvcicqyp0fs9/source/ecp5/trellis_import.py&quot;, line 191, in r_slice
    print(&quot;ref %s %s&quot; % (name, comment))
    ~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
OSError: [Errno 28] No space left on device
Exception ignored while flushing sys.stdout:
OSError: [Errno 28] No space left on device
Exception ignored while flushing sys.stdout:
OSError: [Errno 28] No space left on device
make[2]: *** [ecp5/CMakeFiles/nextpnr-ecp5-chipdb.dir/build.make:98: ecp5/chipdb-25k.bba] Error 120
make[2]: *** [ecp5/CMakeFiles/nextpnr-ecp5-chipdb.dir/build.make:106: ecp5/chipdb-45k.bba] Error 120
make[1]: *** [CMakeFiles/Makefile2:1134: ecp5/CMakeFiles/nextpnr-ecp5-chipdb.dir/all] Error 2
make: *** [Makefile:146: all] Error 2</pre>

python315Packages.sigrok
<pre>fatal error: too many errors emitted, stopping now [-ferror-limit=]
  197 |         ((*(rh)-&gt;cl_ops-&gt;cl_call)(rh, proc, xargs, argsp, xres, resp, secs))
      |                                                           ^~~~
src/scpi/vxi_clnt.c:248:3: warning: cast from &#x27;int (*)(XDR *, Device_Error *)&#x27; (aka &#x27;int (*)(struct __rpc_xdr *, struct Device_Error *)&#x27;) to &#x27;xdrproc_t&#x27; (aka &#x27;int (*)(struct __rpc_xdr *, void *, unsigned int)&#x27;) converts to incompatible function type [-Wcast-function-type-mismatch]
  248 |                 (xdrproc_t) xdr_Device_Error, (caddr_t) &amp;clnt_res,
      |                 ^~~~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/r2bizi7z4icdkizlm707qkp97q1kjz02-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/rpc/clnt.h:197:52: note: expanded from macro &#x27;clnt_call&#x27;
  197 |         ((*(rh)-&gt;cl_ops-&gt;cl_call)(rh, proc, xargs, argsp, xres, resp, secs))
      |                                                           ^~~~
src/scpi/vxi_clnt.c:262:3: warning: cast from &#x27;int (*)(XDR *, Device_SrqParms *)&#x27; (aka &#x27;int (*)(struct __rpc_xdr *, struct Device_SrqParms *)&#x27;) to &#x27;xdrproc_t&#x27; (aka &#x27;int (*)(struct __rpc_xdr *, void *, unsigned int)&#x27;) converts to incompatible function type [-Wcast-function-type-mismatch]
20 errors generated.
  262 |                 (xdrproc_t) xdr_Device_SrqParms, (caddr_t) argp,
      |                 ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/r2bizi7z4icdkizlm707qkp97q1kjz02-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/rpc/clnt.h:197:38: note: expanded from macro &#x27;clnt_call&#x27;
  197 |         ((*(rh)-&gt;cl_ops-&gt;cl_call)(rh, proc, xargs, argsp, xres, resp, secs))
      |                                             ^~~~~
32 warnings generated.
make[1]: *** [Makefile:4325: src/scpi/vxi_xdr.lo] Error 1
make[1]: *** Waiting for unfinished jobs....
make: *** [Makefile:2304: all] Error 2</pre>
