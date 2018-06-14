From: "woffs" <woffs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/zfs: requestEncryptionCredentials only handles rootPool
Date: Thu, 14 Jun 2018 17:31:08 +0000
Message-ID: <41838.c397375960@nixpkgs.nixlore.dev>
In-Reply-To: <41838@nixpkgs.nixlore.dev>
References: <41838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41838#issuecomment-397375960
X-GitHub-Login: woffs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess loading the keys is a necessary prerequisite for an encrypted dataset before it can get mounted. So there is one of these things to be done:

- load all keys in zfs-import.service (#41846), or
- make a separate option for loading keys in zfs-import.service, or
- make an option to do mount -al instead of mount -a in zfs-mount.service, or
- something else more beautiful

:-) thank you
