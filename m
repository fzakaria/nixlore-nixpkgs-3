From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Use the kernels merge_config.sh instead of generate-config.pl
Date: Mon, 18 May 2020 16:14:58 +0000
Message-ID: <88073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88073
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Per information I've been given, we should probably be using https://github.com/torvalds/linux/blob/60bef52c7a68257048f34ce32b8300def71a3de0/scripts/kconfig/merge_config.sh to merge our extra kernel configuration options into the kernel configuration, instead of whatever we do in `generate-config.pl`. 

Is there any reason this was avoided or is it coincidental? 
cc @teto @Infinisil @edolstra 

I'm told generate-config is naive and it's an existing problem that dependencies of settings will not be enabled when you enable a setting, leading to somewhat obscure errors mostly of the form:
```
Error in reading or end of file.
```
when configuring the kernel, in the `linux-config` derivation.

Edit:
`I wouldn't call it naive, I am sure that these problems can be fixed with the script. The actual issue is the dependency handling, so that should be fixed. Whether it is done by changing the script for fixing the current one doesn't matter.`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/88073
