From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cc-wrapper: Hygiene and `set -u`
Date: Mon, 31 Jul 2017 22:17:17 +0000
Message-ID: <27672.c319212568@nixpkgs.nixlore.dev>
In-Reply-To: <27672@nixpkgs.nixlore.dev>
References: <27672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27672#issuecomment-319212568
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LnL7 Just saw. Well non-`nativeBuildInput` (which is where `stdenv.cc` is injected) cc-wrapper should *not* ignore those flags. But I think I have a solution.

1. The setup hook will keep a "set" off the rolls the specific cc-wrapper is used in. Something like:
   ``` 
   if isPreNativeBuildInput; NIX_CC_WRAPPER_${salt}_ROLE+=("BUILD_"); fi
   if isNativeBuildInput; NIX_CC_WRAPPER_${salt}_ROLE+=(""); fi
   if isBuildInput; NIX_CC_WRAPPER_${salt}_ROLE+=("TARGET_"); fi
   ```
   N.B. These conditions will be faked with `crossConfig` like this PR until https://github.com/NixOS/nixpkgs/pull/26805

2. The env hook (for-each-ed on each dep) will append to the role-specific, not salt-specific names (e.g. `NIX_TARGET_CFLAGS_COMPILE`). Since the setup hook is run for each included cc-wrapper dep, it still only works on one sort of dependency at a time (not all roles).

3. `add-flags.sh` will iterate through `NIX_CC_WRAPPER_${salt}_ROLE` and agglomerate in non-exported camel-case names.

4. The wrapper scripts will only use the camel-case names.
