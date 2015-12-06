From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemctl --user stopped working
Date: Sun, 06 Dec 2015 08:55:09 +0000
Message-ID: <11480.c162288160@nixpkgs.nixlore.dev>
In-Reply-To: <11480@nixpkgs.nixlore.dev>
References: <11480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11480#issuecomment-162288160
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ journalctl --boot | grep -i pam
déc. 06 09:15:52 luz3 systemd[1]: systemd 227 running in system mode. (+PAM -AUDIT -SELINUX +IMA -APPARMOR -SMACK -SYSVINIT +UTMP -LIBCRYPTSETUP +GCRYPT -GNUTLS +ACL +XZ -LZ4 +SECCOMP +BLKID -ELFUTILS +KMOD -IDN)
déc. 06 09:15:56 luz3 systemd[847]: pam_unix(systemd-user:session): session opened for user gdm by (uid=0)
déc. 06 09:16:22 luz3 gdm-password][1071]: gkr-pam: no password is available for user
déc. 06 09:16:26 luz3 gdm-password][1071]: pam_unix(gdm-password:session): session opened for user cassou by (unknown)(uid=0)
déc. 06 09:16:26 luz3 systemd[1077]: pam_unix(systemd-user:session): session opened for user cassou by (uid=0)
déc. 06 09:16:26 luz3 systemd[1078]: pam_unix(systemd-user:session): session closed for user cassou
déc. 06 09:16:47 luz3 systemd[848]: pam_unix(systemd-user:session): session closed for user gdm
déc. 06 09:30:32 luz3 pkexec[2046]: pam_unix(polkit-1:session): session opened for user root by (uid=1000)
déc. 06 09:30:33 luz3 pkexec[2053]: pam_unix(polkit-1:session): session opened for user root by (uid=1000)
déc. 06 09:30:33 luz3 pkexec[2059]: pam_unix(polkit-1:session): session opened for user root by (uid=1000)
déc. 06 09:30:33 luz3 pkexec[2065]: pam_unix(polkit-1:session): session opened for user root by (uid=1000)
déc. 06 09:30:34 luz3 pkexec[2071]: pam_unix(polkit-1:session): session opened for user root by (uid=1000)
déc. 06 09:30:35 luz3 pkexec[2077]: pam_unix(polkit-1:session): session opened for user root by (uid=1000)
déc. 06 09:53:04 luz3 gdm-password][2517]: gkr-pam: no password is available for user
déc. 06 09:53:04 luz3 gdm-password][2517]: pam_unix(gdm-password:auth): authentication failure; logname= uid=0 euid=0 tty= ruser= rhost=  user=cassou
déc. 06 09:53:08 luz3 gdm-password][2521]: gkr-pam: no password is available for user
```
