From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: i686 swap problems in tests (master)
Date: Thu, 23 Feb 2017 14:34:18 +0000
Message-ID: <23107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23107
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

We're reproducibly getting problems in the hibernate test, but only on i686-linux.
```
machine# [   11.350824] swapon[633]: swapon: /dev/vdb: read swap header failed
machine# [   11.358592] systemd[1]: dev-vdb.swap: Swap process exited, code=exited status=255
machine# [   11.372330] systemd[1]: Failed to activate swap /dev/vdb.
machine# [   11.377620] systemd[1]: Dependency failed for Swap.
machine# [   11.382812] systemd[1]: swap.target: Job swap.target/start failed with result 'dependency'.
machine# [   11.392925] systemd[1]: dev-vdb.swap: Unit entered failed state.
```

As a result, the channel is blocked, missing security updates, etc.  I don't know if the problem also happens outside VM or outside tests.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/23107
