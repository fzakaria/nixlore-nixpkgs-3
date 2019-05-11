From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: AppArmor fails to load with kernel 5.1.0
Date: Sat, 11 May 2019 16:14:37 +0000
Message-ID: <61145.c491524131@nixpkgs.nixlore.dev>
In-Reply-To: <61145@nixpkgs.nixlore.dev>
References: <61145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61145#issuecomment-491524131
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, from my testing it seems that the selinux lsm is selected by the kernel at boot instead of apparmor for whatever reason under 5.1. I do note that `linux_latest.configfile` no longer explicitly sets the default `security=` boot parameter to `"apparmor"`.

Can you check `dmesg` output? When apparmor is selected, you should see something like 
"AppArmor: AppArmor Filesystem Enabled"; if that is missing, look for mentions of selinux.

Explicitly setting `boot.kernelParams = [  "security=apparmor" ];` fixes the issue on my end; I'll push a patch to that effect.
