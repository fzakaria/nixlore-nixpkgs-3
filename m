From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spectre-meltdown-checker: init at 0.29
Date: Sun, 14 Jan 2018 15:13:16 +0000
Message-ID: <33858.c357518348@nixpkgs.nixlore.dev>
In-Reply-To: <33858@nixpkgs.nixlore.dev>
References: <33858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33858#issuecomment-357518348
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I usually apply the following patch to the script. That removes the need to specify the kernel manually on Nix. I will open a PR (https://github.com/speed47/spectre-meltdown-checker/pull/79) with the upstream repo for that.. finally....

```diff
diff --git a/spectre-meltdown-checker.sh b/spectre-meltdown-checker.sh
index 75f186c..9d6eb5f 100755
--- a/spectre-meltdown-checker.sh
+++ b/spectre-meltdown-checker.sh
@@ -487,6 +487,7 @@ if [ "$opt_live" = 1 ]; then
                [ -e /boot/kernel-$( uname -r) ] && opt_kernel=/boot/kernel-$( uname -r)
                [ -e /boot/bzImage-$(uname -r) ] && opt_kernel=/boot/bzImage-$(uname -r)
                [ -e /boot/kernel-genkernel-$(uname -m)-$(uname -r) ] && opt_kernel=/boot/kernel-genkernel-$(uname -m)-$(uname -r)
+               [ -e /run/booted-system/kernel ] && opt_kernel=/run/booted-system/kernel
        fi

        # system.map
```
