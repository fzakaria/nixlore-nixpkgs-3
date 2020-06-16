From: "lschuermann" <lschuermann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tpm2-abrmd: 2.2.0 -> 2.3.0
Date: Tue, 16 Jun 2020 07:20:37 +0000
Message-ID: <74665.c644582407@nixpkgs.nixlore.dev>
In-Reply-To: <74665@nixpkgs.nixlore.dev>
References: <74665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74665#issuecomment-644582407
X-GitHub-Login: lschuermann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mhm, acutally this seems to break `abrmd` on my system
```
tss@nixos $ /nix/store/xpry3r6gd9bydl9mklh8w8anp6ri09wx-tpm2-abrmd-2.3.0/bin/tpm2-abrmd

** (process:16419): WARNING **: 09:11:50.570: tcti_conf before: "device:/dev/tpm0"

** (tpm2-abrmd:16419): WARNING **: 09:11:50.572: tcti_conf after: "device:/dev/tpm0"
ERROR:tcti:src/tss2-tcti/tctildr.c:418:Tss2_TctiLdr_Initialize_Ex() Failed to instantiate TCTI 

** (tpm2-abrmd:16419): CRITICAL **: 09:11:50.572: init_thread_func: failed to create TCTI with conf "device:/dev/tpm0"

(tpm2-abrmd:16419): GLib-GIO-CRITICAL **: 09:11:50.572: g_bus_unown_name: assertion 'owner_id > 0' failed
```

This behavior is usually seen when no TPM is installed or the permissions are wrong. Given that my _exact_ setup (using identical permissions) works with the previous version of the `abrmd` leads me to believe this update could be responsible for breaking this. I will investigate further, given that [2.3.1](https://github.com/tpm2-software/tpm2-abrmd/releases/tag/2.3.1) fixes infrastructure around this exact error for systems without a TPM2 present (note: does not apply to me!) I might as well test this version and create a PR on the latest release.
