From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] replace deprecated usage of PermissionsStartOnly (part 2)
Date: Tue, 30 Apr 2019 22:26:00 +0000
Message-ID: <56265.c488137908@nixpkgs.nixlore.dev>
In-Reply-To: <56265@nixpkgs.nixlore.dev>
References: <56265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56265#issuecomment-488137908
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure if I properly understand the problem outlined in the commit message of our [systemd patch](https://github.com/NixOS/systemd/commit/d046688224cfc49a584bda0415b710d90649ab52).

The commit message describes the problem as `sshd.service` depending indirectly on `sysinit.target`, and `systemd-tmpfiles-setup.service` pulling in `local-fs.target` (by setting `Before=local-fs.target`).

Please correct me if I'm wrong:
I can only guess the practical issue that we wanted to workaround was `sshd.service` not starting, because systemd was still waiting for filesystems to be mounted, while these filesystems needed keyfiles, which should be provisioned through nixops `send-keys` (over ssh).


First of all, `sshd.service`, and a dependency on `sysinit.target` isn't really special. systemd automatically adds `sysinit.target` to the `Requires=` and `After=` of all services not explicitly setting `DefaultDependencies=no` (which is meant for pre-sysinit services that declare all their dependencies explicitly)

In general, having `systemd-tmpfiles-setup.service` setting `Before=sysinit.target` makes sense, because we can then be sure tmpfiles are set up before any "regular unit" is started (and don't have to explicitly let services relying on tmpfiles.d depend on `systemd-tmpfiles-setup.service`).

On the other hand, `After=local-fs.target` being set for `systemd-tmpfiles-setup.service` also is a good thing, because we normally only want to create tmpfiles after filesystems are mounted, as we'd otherwise create tmpfiles too early, and mount the filesystem over the (now shadowed) tmpfiles structure.

So I really think the upstream behaviour is reasonable.

If that whole patch is just to unblock sshd in case of keyfiles provisioned through nixops, can't we recommend adding the `_netdev` fstab option to all mountpoints needing such keyfiles, or describe them through `systemd.mount` or `systemd.automount` files for these volumes (instead of adding them to `/etc/fstab`)?

In both ways, they should not become part of `local-fs.target`, and not block tmpfiles.d and sshd startup.
