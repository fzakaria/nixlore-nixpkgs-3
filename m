From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: /tmp tmpfs is using the systemd upstream mount.
Date: Fri, 04 May 2018 15:06:58 +0000
Message-ID: <14777.c386630782@nixpkgs.nixlore.dev>
In-Reply-To: <14777@nixpkgs.nixlore.dev>
References: <14777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14777#issuecomment-386630782
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don’t know if this has changed since the report, but it seems you *can* configure `tmp.mount`:

```nix
{
  boot.tmpOnTmpfs = true;
  systemd.mounts = [{
    where = "/tmp";
    what = "tmpfs";
    options = "1777,strictatime,nosuid,nodev,size=30%";
  }];
}
```

This generates an override file at `/etc/systemd/system/tmp.mount.d/overrides.conf`:

```ini
[Unit]

[Mount]
Options=mode=1777,strictatime,nosuid,nodev,size=30%
What=tmpfs
Where=/tmp
```

Perhaps the syntax could be made nicer (if `systemd.mounts` accepted a set with `where` as the key, and `what` were made optional, we could just write `systemd.mounts."/tmp".options = "1777,strictatime,nosuid,nodev,size=30%";`).
