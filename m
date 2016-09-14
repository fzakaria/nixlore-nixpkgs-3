From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pam: clean up generated files (no functional change)
Date: Wed, 14 Sep 2016 10:45:28 +0000
Message-ID: <18580.c246974605@nixpkgs.nixlore.dev>
In-Reply-To: <18580@nixpkgs.nixlore.dev>
References: <18580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18580#issuecomment-246974605
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Basically, instead of this generated file:

```
$ nix-build nixos -A config.system.build.etc >/dev/null && cat result/etc/pam.d/chfn
# Account management.
account sufficient pam_unix.so



# Authentication management.
auth sufficient pam_rootok.so






auth sufficient pam_unix.so  likeauth try_first_pass




auth required pam_deny.so

# Password management.
password requisite pam_unix.so nullok sha512






# Session management.
session required pam_env.so envfile=/nix/store/s2l59yksjypyy8rngivxhlcfgw3v2105-pam-environment
session required pam_unix.so









session required /nix/store/qk5qxkq93dac6mdggln52ki9qs48k74p-linux-pam-1.2.1/lib/security/pam_limits.so conf=/nix/store/wbba242qfrn76ldpgfsb7wqhn3c7x88p-limits.conf



```

we get this:

```
$ nix-build nixos -A config.system.build.etc >/dev/null && cat result/etc/pam.d/chfn
# Account management.
account sufficient pam_unix.so

# Authentication management.
auth sufficient pam_rootok.so
auth sufficient pam_unix.so likeauth try_first_pass
auth required pam_deny.so

# Password management.
password requisite pam_unix.so nullok sha512

# Session management.
session required pam_env.so envfile=/nix/store/s2l59yksjypyy8rngivxhlcfgw3v2105-pam-environment
session required pam_unix.so
session required /nix/store/qk5qxkq93dac6mdggln52ki9qs48k74p-linux-pam-1.2.1/lib/security/pam_limits.so conf=/nix/store/wbba242qfrn76ldpgfsb7wqhn3c7x88p-limits.conf
```

Much better :-)
