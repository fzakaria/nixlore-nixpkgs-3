From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yubikey-manager-qt: 1.1.1 -> 1.1.2
Date: Wed, 03 Jul 2019 06:41:04 +0000
Message-ID: <64232.c507961784@nixpkgs.nixlore.dev>
In-Reply-To: <64232@nixpkgs.nixlore.dev>
References: <64232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64232#issuecomment-507961784
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Either download from Cachix:
> 
> ```
> nix-store -r /nix/store/xnvbpxyacy59j92gymcpyjc07asgm2ha-yubikey-manager-qt-1.1.2 \
>   --option binary-caches 'https://cache.nixos.org/ https://r-ryantm.cachix.org/' \
>   --option trusted-public-keys '
>   r-ryantm.cachix.org-1:gkUbLkouDAyvBdpBX0JOdIiD2/DP1ldF3Z3Y6Gqcc4c=
>   cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
>   '
> ```

this command fails for me:
```
warning: ignoring untrusted substituter 'https://r-ryantm.cachix.org/'
don't know how to build these paths:
  /nix/store/xnvbpxyacy59j92gymcpyjc07asgm2ha-yubikey-manager-qt-1.1.2
error: build of '/nix/store/xnvbpxyacy59j92gymcpyjc07asgm2ha-yubikey-manager-qt-1.1.2' failed
```

So, after building via `nix-build -A yubikey-manager-qt https://github.com/r-ryantm/nixpkgs/archive/2a5e0375157a3b503922d73a4f1f88b12f5d6668.tar.gz` I could start the application.

I did insert my Yubikey which was detected. But, clicking on Applications -> OTP just displays a short message in a red box: "open_device_failed".

Log:
```
2019-07-03T08:41:21+0200 DEBUG [ykman.descriptor.Descriptor.open_device:84] transports: 0x1, self.mode.transports: 0x7
2019-07-03T08:41:21+0200 DEBUG [ykman.descriptor.open_device:89] Opening driver for serial: None, type: YUBIKEY.YK4, mode: OTP+FIDO+CCID
2019-07-03T08:41:21+0200 DEBUG [ykman.descriptor.open_device:91] Attempt 1 of 10
2019-07-03T08:41:21+0200 DEBUG [ykman.driver_otp.open_devices:222] Failed to open key at position 0
2019-07-03T08:41:21+0200 DEBUG [ykman.descriptor.open_device:110] Sleeping for 0.100000 s
2019-07-03T08:41:21+0200 DEBUG [ykman.descriptor.open_device:91] Attempt 2 of 10
2019-07-03T08:41:21+0200 DEBUG [ykman.driver_otp.open_devices:222] Failed to open key at position 0
2019-07-03T08:41:21+0200 DEBUG [ykman.descriptor.open_device:110] Sleeping for 0.200000 s
2019-07-03T08:41:21+0200 DEBUG [ykman.descriptor.open_device:91] Attempt 3 of 10
2019-07-03T08:41:21+0200 DEBUG [ykman.driver_otp.open_devices:222] Failed to open key at position 0
2019-07-03T08:41:21+0200 DEBUG [ykman.descriptor.open_device:110] Sleeping for 0.300000 s
2019-07-03T08:41:21+0200 DEBUG [ykman.descriptor.open_device:91] Attempt 4 of 10
2019-07-03T08:41:21+0200 DEBUG [ykman.driver_otp.open_devices:222] Failed to open key at position 0
2019-07-03T08:41:21+0200 DEBUG [ykman.descriptor.open_device:110] Sleeping for 0.400000 s
2019-07-03T08:41:22+0200 DEBUG [ykman.descriptor.open_device:91] Attempt 5 of 10
2019-07-03T08:41:22+0200 DEBUG [ykman.driver_otp.open_devices:222] Failed to open key at position 0
2019-07-03T08:41:22+0200 DEBUG [ykman.descriptor.open_device:110] Sleeping for 0.500000 s
2019-07-03T08:41:22+0200 DEBUG [ykman.descriptor.open_device:91] Attempt 6 of 10
2019-07-03T08:41:22+0200 DEBUG [ykman.driver_otp.open_devices:222] Failed to open key at position 0
2019-07-03T08:41:22+0200 DEBUG [ykman.descriptor.open_device:110] Sleeping for 0.600000 s
2019-07-03T08:41:23+0200 DEBUG [ykman.descriptor.open_device:91] Attempt 7 of 10
2019-07-03T08:41:23+0200 DEBUG [ykman.driver_otp.open_devices:222] Failed to open key at position 0
2019-07-03T08:41:23+0200 DEBUG [ykman.descriptor.open_device:110] Sleeping for 0.700000 s
2019-07-03T08:41:23+0200 DEBUG [ykman.descriptor.open_device:91] Attempt 8 of 10
2019-07-03T08:41:23+0200 DEBUG [ykman.driver_otp.open_devices:222] Failed to open key at position 0
2019-07-03T08:41:23+0200 DEBUG [ykman.descriptor.open_device:110] Sleeping for 0.800000 s
2019-07-03T08:41:24+0200 DEBUG [ykman.descriptor.open_device:91] Attempt 9 of 10
2019-07-03T08:41:24+0200 DEBUG [ykman.driver_otp.open_devices:222] Failed to open key at position 0
2019-07-03T08:41:24+0200 DEBUG [ykman.descriptor.open_device:110] Sleeping for 0.900000 s
2019-07-03T08:41:25+0200 DEBUG [ykman.descriptor.open_device:91] Attempt 10 of 10
2019-07-03T08:41:25+0200 DEBUG [ykman.driver_otp.open_devices:222] Failed to open key at position 0
2019-07-03T08:41:25+0200 DEBUG [ykman.descriptor.open_device:110] Sleeping for 1.000000 s
2019-07-03T08:41:26+0200 DEBUG [ykman.descriptor.open_device:112] No matching device found
```
