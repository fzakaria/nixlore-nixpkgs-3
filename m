From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/initrd: add PKCS#11 support for LUKS unlocking
Date: Sun, 27 Dec 2026 17:02:56 +0000
Message-ID: <607101.rc5067454574@nixpkgs.nixlore.dev>
In-Reply-To: <607101.patch.b24704394769@nixpkgs.nixlore.dev>
References: <607101@nixpkgs.nixlore.dev> <607101.patch.b24704394769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607101#discussion_r5067454574
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/pcscd.nix b/nixos/modules/services/hardware/pcscd.nix
> @@ -101,43 +145,124 @@ in
> [...]
> +    (lib.mkIf cfg.enable {
> +      environment.etc."reader.conf.d/nixos.conf" = {
> +        source = cfgFile;
>  
> -    systemd.sockets.pcscd.wantedBy = [ "sockets.target" ];
> +        # pcscd skips non-regular files when scanning reader.conf.d,
> +        # including the symlinks environment.etc creates by default.
> +        mode = "0444";

@flokli: without `mode = "0444"`, we observed 13 failures in `nixosTests.yb`, namely:
```
t2_list_readers
t2_list_devices
t2_read_object_missing
t2_write_read_object
t2_write_wrong_mgmt_key
t2_verify_pin
t2_generate_key
t2_generate_key_no_auth
t2_ecdh
t2_generate_certificate
t2_exclusive_makes_others_wait
t2_exclusive_is_reentrant
t2_concurrent_connections
```
All failed with the same error:
with_vsc: vpcd not available (Connection refused (os error 111))
(run pcscd with the vsmartcard-vpcd driver)

See <https://github.com/LudovicRousseau/PCSC/blob/2.5.4/src/configfile.l#L277>, `DBGetReaderListDir()` skips non-regular files when scanning the configuration directory.

Note that failure reproduces on unmodified master (efcc7d145557). All 13 tests pass with the fix.
