From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fprintd, libfprint : update to 1.90.1
Date: Tue, 19 May 2020 10:36:57 +0000
Message-ID: <75435.c630736256@nixpkgs.nixlore.dev>
In-Reply-To: <75435@nixpkgs.nixlore.dev>
References: <75435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75435#issuecomment-630736256
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried running it with
```
    substituteInPlace tests/pam/meson.build --replace PAM_WRAPPER_DEBUGLEVEL=2 PAM_WRAPPER_DEBUGLEVEL=3
```
in `postPatch` does not lead to much more info:
```
PWRAP_DEBUG[<unknown> (987)] - pwrap_init: Initialize pam_wrapper
PWRAP_TRACE[<unknown> (987)] - pwrap_init: pam_wrapper config dir: /tmp/pam.7
PWRAP_TRACE[<unknown> (987)] - pwrap_init: PAM path: /nix/store/cjwsxn95qzjbhxdilbb3g87xqdx66vvq-openpam-20170430/lib/libpam.so
PWRAP_TRACE[<unknown> (987)] - pwrap_init: PAM library: libpam.so.2.0.0
PWRAP_TRACE[<unknown> (987)] - pwrap_init: Reconstructed PAM path: /nix/store/cjwsxn95qzjbhxdilbb3g87xqdx66vvq-openpam-20170430/lib/libpam.so.2.0.0
PWRAP_DEBUG[<unknown> (987)] - pwrap_init: Copy /nix/store/cjwsxn95qzjbhxdilbb3g87xqdx66vvq-openpam-20170430/lib/libpam.so.2.0.0 to /tmp/pam.7/lib/libpam.so.0
PWRAP_TRACE[<unknown> (987)] - pwrap_init: Using libpam path: /tmp/pam.7/lib/libpam.so.0
PWRAP_DEBUG[<unknown> (987)] - copy_confdir: Copy config files from /build/source/build/tests/pam/services to /tmp/pam.7
PWRAP_TRACE[<unknown> (987)] - copy_ftw: Copying /build/source/build/tests/pam/services/fprintd-pam-test
PWRAP_DEBUG[<unknown> (987)] - pwrap_init: Successfully initialized pam_wrapper
PWRAP_DEBUG[<unknown> (1086)] - pwrap_init: Initialize pam_wrapper
PWRAP_TRACE[<unknown> (1086)] - pwrap_init: pam_wrapper config dir: /tmp/pam.T
PWRAP_TRACE[<unknown> (1086)] - pwrap_init: PAM path: /nix/store/cjwsxn95qzjbhxdilbb3g87xqdx66vvq-openpam-20170430/lib/libpam.so
PWRAP_TRACE[<unknown> (1086)] - pwrap_init: PAM library: libpam.so.2.0.0
PWRAP_TRACE[<unknown> (1086)] - pwrap_init: Reconstructed PAM path: /nix/store/cjwsxn95qzjbhxdilbb3g87xqdx66vvq-openpam-20170430/lib/libpam.so.2.0.0
PWRAP_DEBUG[<unknown> (1086)] - pwrap_init: Copy /nix/store/cjwsxn95qzjbhxdilbb3g87xqdx66vvq-openpam-20170430/lib/libpam.so.2.0.0 to /tmp/pam.T/lib/libpam.so.0
PWRAP_TRACE[<unknown> (1086)] - pwrap_init: Using libpam path: /tmp/pam.T/lib/libpam.so.0
PWRAP_DEBUG[<unknown> (1086)] - copy_confdir: Copy config files from /build/source/build/tests/pam/services to /tmp/pam.T
PWRAP_TRACE[<unknown> (1086)] - copy_ftw: Copying /build/source/build/tests/pam/services/fprintd-pam-test
PWRAP_DEBUG[<unknown> (1086)] - pwrap_init: Successfully initialized pam_wrapper
PWRAP_DEBUG[<unknown> (1149)] - pwrap_init: Initialize pam_wrapper
PWRAP_TRACE[<unknown> (1149)] - pwrap_init: pam_wrapper config dir: /tmp/pam.M
PWRAP_TRACE[<unknown> (1149)] - pwrap_init: PAM path: /nix/store/cjwsxn95qzjbhxdilbb3g87xqdx66vvq-openpam-20170430/lib/libpam.so
PWRAP_TRACE[<unknown> (1149)] - pwrap_init: PAM library: libpam.so.2.0.0
PWRAP_TRACE[<unknown> (1149)] - pwrap_init: Reconstructed PAM path: /nix/store/cjwsxn95qzjbhxdilbb3g87xqdx66vvq-openpam-20170430/lib/libpam.so.2.0.0
PWRAP_DEBUG[<unknown> (1149)] - pwrap_init: Copy /nix/store/cjwsxn95qzjbhxdilbb3g87xqdx66vvq-openpam-20170430/lib/libpam.so.2.0.0 to /tmp/pam.M/lib/libpam.so.0
PWRAP_TRACE[<unknown> (1149)] - pwrap_init: Using libpam path: /tmp/pam.M/lib/libpam.so.0
PWRAP_DEBUG[<unknown> (1149)] - copy_confdir: Copy config files from /build/source/build/tests/pam/services to /tmp/pam.M
PWRAP_TRACE[<unknown> (1149)] - copy_ftw: Copying /build/source/build/tests/pam/services/fprintd-pam-test
PWRAP_DEBUG[<unknown> (1149)] - pwrap_init: Successfully initialized pam_wrapper
PWRAP_TRACE[<unknown> (987)] - pwrap_pam_start: pam_start service=fprintd-pam-test, user=toto
PWRAP_DEBUG[<unknown> (987)] - pwrap_load_lib_handle: Opened /tmp/pam.7/lib/libpam.so.0

PWRAP_TRACE[<unknown> (987)] - pwrap_pam_start: pam_start rc=4
PWRAP_TRACE[<unknown> (987)] - pwrap_destructor: entering pwrap_destructor
PWRAP_TRACE[<unknown> (987)] - pwrap_destructor: destructor called for pam_wrapper dir /tmp/pam.7
PWRAP_TRACE[<unknown> (987)] - p_rmdirs_at: p_rmdirs_at removing /tmp/pam.7 at CWD

PWRAP_TRACE[<unknown> (987)] - p_rmdirs_at: p_rmdirs_at removing lib at fd=3
```
only that it must be failing somewhere in `libpam_pam_start`.

Replacing openpam by linux-pam seems to fix it, though.
