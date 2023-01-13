From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild test (and switch) causes pam_mount to remount
Date: Fri, 13 Jan 2023 12:33:29 +0000
Message-ID: <44586.c1381791567@nixpkgs.nixlore.dev>
In-Reply-To: <44586@nixpkgs.nixlore.dev>
References: <44586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44586#issuecomment-1381791567
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So I have been carrying the mentioned patch on my side since this was first mentioned. I have a laptop running unstable with an encrypted home and so far there has been zero problems. Maybe you can share your nixos config?

Do you still have these error indicating pam_mount tries to mount again (not remount):

```
(mount.c:68): Messages from underlying mount program:
(mount.c:72): Device _dev_nvme0n1p3 already exists.
(mount.c:72): crypt_activate_by_passphrase: File exists
(mount.c:72): Device _dev_nvme0n1p3 is still in use.
```
When running `nixos-rebuild switch`?
