From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vaultwarden: 1.37.5 -> 1.38.0
Date: Sun, 20 Dec 2026 21:58:34 +0000
Message-ID: <605225.c7895353202@nixpkgs.nixlore.dev>
In-Reply-To: <605225@nixpkgs.nixlore.dev>
References: <605225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605225#issuecomment-7895353202
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder whether we should try to patch the code to accept openssl instead of aws-lc. See https://github.com/NixOS/nixpkgs/issues/598096#issuecomment-7766661782.
Building with the former fails with
```
warning: aws-lc-sys@0.48.0: Environment Variable found 'AWS_LC_SYS_USE_SYSTEM': '1'
warning: aws-lc-sys@0.48.0: Value: 1 is true.
warning: aws-lc-sys@0.48.0: Emitting configuration: cargo:rustc-cfg=universal
warning: aws-lc-sys@0.48.0: Only dynamic crypto library found in system install; using dynamic linking.
warning: aws-lc-sys@0.48.0: Ignoring candidate AWS-LC at /nix/store/362xghh6d8whkm1zhz7ifl6377agnycz-openssl-3.5.9-dev: Failed to read /nix/store/362xghh6d8whkm1zhz7ifl6377agnycz-openssl-3.5.9-dev/include/openssl/base.h: No such file or directory (os error 2)
warning: aws-lc-sys@0.48.0: Only dynamic crypto library found in system install; using dynamic linking.
warning: aws-lc-sys@0.48.0: Ignoring candidate AWS-LC at /nix/store/362xghh6d8whkm1zhz7ifl6377agnycz-openssl-3.5.9-dev: Failed to read /nix/store/362xghh6d8whkm1zhz7ifl6377agnycz-openssl-3.5.9-dev/include/openssl/base.h: No such file or directory (os error 2)
error: failed to run custom build command for `aws-lc-sys v0.48.0`
```
cc @GrimmTheShrimp
