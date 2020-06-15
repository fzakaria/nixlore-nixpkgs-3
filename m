From: "datafoo" <datafoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Many systemd units are not-found after fresh install
Date: Mon, 15 Jun 2020 07:50:57 +0000
Message-ID: <88597.c643964636@nixpkgs.nixlore.dev>
In-Reply-To: <88597@nixpkgs.nixlore.dev>
References: <88597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88597#issuecomment-643964636
X-GitHub-Login: datafoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Happy to fix these warnings where we cause them (as we did in #87742), but we shouldn't try to patch around systemd downstream if it's caused upstream.

That makes sense.

So, from my understanding, only the followings are not from the native `systemd`:

- [ ] `display-manager.service`, referred to by `systemd-vconsole-setup.service`
- [ ] `dracut-mount.service`, referred to by `zfs-import.target`
- [ ] `nfs-kernel-server.service`, referred to by `zfs-share.service`
- [ ] `nfs-server.service`, referred to by `zfs-share.service`
- [ ] `rpc-statd-notify.service`, referred to by `zfs-share.service`
- [ ] `smb.service`, referred to by `zfs-share.service`
