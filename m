From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] openmw-tes3mp: init at 0.6.0
Date: Thu, 27 Jul 2017 15:35:53 +0000
Message-ID: <27646.c318399262@nixpkgs.nixlore.dev>
In-Reply-To: <27646@nixpkgs.nixlore.dev>
References: <27646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27646#issuecomment-318399262
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

More problems: there are invalid symlinks in the installation:

```
lrwxrwxrwx    2 root root      131 Jan  1  1970 tes3mp-server-default.cfg -> /tmp/nix-build-tes3mp-2017-07-20.drv-0/TES3MP-deploy-7ad5339d044368550d061b3765c264cb670b2f39-src/keepers/tes3mp-server-default.cfg
lrwxrwxrwx    2 root root      131 Jan  1  1970 tes3mp-client-default.cfg -> /tmp/nix-build-tes3mp-2017-07-20.drv-0/TES3MP-deploy-7ad5339d044368550d061b3765c264cb670b2f39-src/keepers/tes3mp-client-default.cfg
lrwxrwxrwx 2 root root 113 Jan  1  1970 examples/resources -> /tmp/nix-build-tes3mp-2017-07-20.drv-0/TES3MP-deploy-7ad5339d044368550d061b3765c264cb670b2f39-src/build/resources
```

Because of this `tes3mp-server` doesn't run.
