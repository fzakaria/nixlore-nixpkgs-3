From: "neilmayhew" <neilmayhew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build fails with 8GB space on /tmp - No space left on device
Date: Fri, 02 Sep 2022 17:02:36 +0000
Message-ID: <54707.c1235725683@nixpkgs.nixlore.dev>
In-Reply-To: <54707@nixpkgs.nixlore.dev>
References: <54707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54707#issuecomment-1235725683
X-GitHub-Login: neilmayhew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have this in `configuration.nix`:

```nix
{
  boot = {
    tmpOnTmpfs = true;
    tmpOnTmpfsSize = "10G";
  };
}
```

Then,

```shellsession
$ systemctl cat tmp.mount
# /etc/systemd/system/tmp.mount
[Unit]

[Mount]
Options=mode=1777,strictatime,rw,nosuid,nodev,size=10G
Type=tmpfs
What=tmpfs
Where=/tmp

$ df -h /tmp
Filesystem      Size  Used Avail Use% Mounted on
tmpfs            10G   36M   10G   1% /tmp
```

The value of `size` is an option that's interpreted by the `tmpfs` filesystem driver and documented in the `tmpfs` man page. Percentage values are relative to available RAM, so `50%` allows `/tmp` to use up to 50% of your RAM.
