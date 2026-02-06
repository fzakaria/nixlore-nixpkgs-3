From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cryptsetup: make systemd token modules discoverable
Date: Fri, 06 Feb 2026 04:49:54 +0000
Message-ID: <487497.rc2772264697@nixpkgs.nixlore.dev>
In-Reply-To: <487497.rc2772021486@nixpkgs.nixlore.dev>
References: <487497@nixpkgs.nixlore.dev> <487497.rc2772021486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487497#discussion_r2772264697
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260206044954.XUvlFTjDqpsHfwMj7BmPPF8UIbyf7OwWetwgbe4-P70@z>

> diff --git a/pkgs/by-name/cr/cryptsetup/package.nix b/pkgs/by-name/cr/cryptsetup/package.nix
> @@ -90,6 +95,10 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    enableParallelBuilding = true;
>  
> +  postFixup = lib.optionals withLuks2ExternalTokens ''
> +    patchelf --add-rpath "${systemd}/lib/cryptsetup" $out/lib/libcryptsetup.so

```
[root@monomyth:/home/numinit/projects/nix/nixpkgs]# systemd-cryptenroll --tpm2-device=auto --tpm2-pcrs=7 /dev/zvol/monomyth/enc/test 
New TPM2 token enrolled as key slot 1.

[root@monomyth:/home/numinit/projects/nix/nixpkgs]# ./result-bin/bin/cryptsetup luksOpen --token-only --test-passphrase --debug  /dev/zvol/monomyth/enc/test
# cryptsetup 2.8.3 processing "./result-bin/bin/cryptsetup luksOpen --token-only --test-passphrase --debug /dev/zvol/monomyth/enc/test"
# Verifying parameters for command open.
# Running command open.
# Installing SIGINT/SIGTERM handler.
# Unblocking interruption on signal.
# Allocating context for crypt device /dev/zvol/monomyth/enc/test.
# Trying to open device /dev/zvol/monomyth/enc/test with direct-io.
# Initialising device-mapper backend library.
# Trying to load any crypt type from device /dev/zvol/monomyth/enc/test.
# Crypto backend (OpenSSL 3.6.0 1 Oct 2025 [default][legacy][threads][argon2]) initialized in cryptsetup library version 2.8.3.
# Detected kernel Linux 6.12.64-xanmod1 x86_64.
# Loading LUKS2 header (repair disabled).
# Acquiring read lock for device /dev/zvol/monomyth/enc/test.
# Opening lock resource file /run/cryptsetup/L_230:400
# Verifying lock handle for /dev/zvol/monomyth/enc/test.
# Device /dev/zvol/monomyth/enc/test READ lock taken.
# Trying to read primary LUKS2 header at offset 0x0.
# Opening locked device /dev/zvol/monomyth/enc/test
# Verifying locked device handle (bdev)
# LUKS2 header version 2 of size 16384 bytes, checksum sha256.
# Checksum:2a7763f29bf0ae08202c2cc6fe7d383035fadbbbde456d9b217d4a39550b2c34 (on-disk)
# Checksum:2a7763f29bf0ae08202c2cc6fe7d383035fadbbbde456d9b217d4a39550b2c34 (in-memory)
# Trying to read secondary LUKS2 header at offset 0x4000.
# Reusing open ro fd on device /dev/zvol/monomyth/enc/test
# LUKS2 header version 2 of size 16384 bytes, checksum sha256.
# Checksum:adaa2ef96378f7ded185a6f2858d63a2bbe57d94a122bae5e17a37cfbb1ab6cf (on-disk)
# Checksum:adaa2ef96378f7ded185a6f2858d63a2bbe57d94a122bae5e17a37cfbb1ab6cf (in-memory)
# Device size 4294967296, offset 16777216.
# Device /dev/zvol/monomyth/enc/test READ lock released.
# PBKDF argon2id, time_ms 2000 (iterations 0), max_memory_kb 1048576, parallel_threads 4.
# Checking volume passphrase [keyslot -1] using token.
# Token 0 unusable for segment 0 with desired keyslot priority 2.
# Trying to load libcryptsetup-token-systemd-tpm2.so.
# Loading symbol cryptsetup_token_open@CRYPTSETUP_TOKEN_1.0.
# Loading symbol cryptsetup_token_buffer_free@CRYPTSETUP_TOKEN_1.0.
# Loading symbol cryptsetup_token_validate@CRYPTSETUP_TOKEN_1.0.
# Loading symbol cryptsetup_token_dump@CRYPTSETUP_TOKEN_1.0.
# Loading symbol cryptsetup_token_open_pin@CRYPTSETUP_TOKEN_1.0.
# Loading symbol cryptsetup_token_version@CRYPTSETUP_TOKEN_1.0.
# Token handler systemd-tpm2-1.0 systemd-v258.2 (258.2) loaded successfully.
# Requesting JSON for token 0.
# Trying to open keyslot 1 with token 0 (type systemd-tpm2).
# Trying to open LUKS2 keyslot 1.
# Running keyslot key derivation.
# Reading keyslot area [0x47000].
# Acquiring read lock for device /dev/zvol/monomyth/enc/test.
# Opening lock resource file /run/cryptsetup/L_230:400
# Verifying lock handle for /dev/zvol/monomyth/enc/test.
# Device /dev/zvol/monomyth/enc/test READ lock taken.
# Reusing open ro fd on device /dev/zvol/monomyth/enc/test
# Device /dev/zvol/monomyth/enc/test READ lock released.
# Verifying key from keyslot 1, digest 0.
# dm version   [ opencount flush ]   [16384] (*1)
# dm versions   [ opencount flush ]   [16384] (*1)
# Detected dm-ioctl version 4.48.0.
# Detected dm-crypt version 1.28.0.
# Device-mapper backend running with UDEV support enabled.
Key slot 1 unlocked.
# Releasing crypt device /dev/zvol/monomyth/enc/test context.
# Releasing device-mapper backend.
# Closing read only fd for /dev/zvol/monomyth/enc/test.
Command successful.
# Unloading systemd-tpm2 token handler.

[root@monomyth:/home/numinit/projects/nix/nixpkgs]# strace ./result-bin/bin/cryptsetup luksOpen --token-only --test-passphrase --debug  /dev/zvol/monomyth/enc/test 2>&1 | grep /run/current-system
openat(AT_FDCWD, "/run/current-system/sw/lib/locale/locale-archive", O_RDONLY|O_CLOEXEC) = 3
openat(AT_FDCWD, "/run/current-system/sw/lib/cryptsetup/glibc-hwcaps/x86-64-v4/libcryptsetup-token-systemd-tpm2.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/run/current-system/sw/lib/cryptsetup/glibc-hwcaps/x86-64-v4/", 0x7fff33401730, 0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/run/current-system/sw/lib/cryptsetup/glibc-hwcaps/x86-64-v3/libcryptsetup-token-systemd-tpm2.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/run/current-system/sw/lib/cryptsetup/glibc-hwcaps/x86-64-v3/", 0x7fff33401730, 0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/run/current-system/sw/lib/cryptsetup/glibc-hwcaps/x86-64-v2/libcryptsetup-token-systemd-tpm2.so", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)
newfstatat(AT_FDCWD, "/run/current-system/sw/lib/cryptsetup/glibc-hwcaps/x86-64-v2/", 0x7fff33401730, 0) = -1 ENOENT (No such file or directory)
openat(AT_FDCWD, "/run/current-system/sw/lib/cryptsetup/libcryptsetup-token-systemd-tpm2.so", O_RDONLY|O_CLOEXEC) = 6

```
