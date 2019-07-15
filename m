From: "jameysharp" <jameysharp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] resolvconf service: init
Date: Mon, 15 Jul 2019 18:09:03 +0000
Message-ID: <62955.c511509930@nixpkgs.nixlore.dev>
In-Reply-To: <62955@nixpkgs.nixlore.dev>
References: <62955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62955#issuecomment-511509930
X-GitHub-Login: jameysharp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I endorse commit 01b90dce78ee3906def0fc8d800217a3f9f40aa7! I've re-read it carefully after all these changes and I think it should be merged as-is. I can't do that myself though.

---

I'll outline what I'm thinking should work for making a systemd unit replace the `@useHostResolvConf@` block in `system/boot/stage-2-init.sh`, but just to be clear: I do not think the change I'm about to describe should be in this commit. You have a nice unit of work here as it stands, and if what I'm about to propose turns out to have some subtle failure mode, I'd rather people be able to revert it by itself...

Let's consider the constraints. This statement needs to:

- Run before any other invocation of `resolvconf`.
- Run at most once _per boot_. When the container is booted a second time, this statement should run again.

It must not run if, for example, the activation script is re-run, even if the relevant configuration changes; and the admin should be protected from accidentally running it.

I think a configuration like this should work:

```nix
{
  systemd.services.host-resolvconf = {
    # ensure that no matter what else happens, this happens during initial boot
    wantedBy = [ "sysinit.target" ];

    # ensure network managers don't start until this is done
    wants = [ "network-pre.target" ];
    before = [ "network-pre.target" ];

    unitConfig = {
      # protect the admin or switch-to-configuration from accidentally running this again
      RefuseManualStart = true;

      # make systemd remember that this already ran, so no dependency can pull it in again
      RefuseManualStop = true;
      RemainAfterExit = true;

      # only run if there's something to do
      ConditionFileNotEmpty = "/etc/resolv.conf";
      StandardInput = "file:/etc/resolv.conf";
      ExecStart = "${pkgs.openresolv}/bin/resolvconf -m 1000 -a host";
    };
  };
}
```
