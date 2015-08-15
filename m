From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: open-vm-tools spams the logs
Date: Sat, 15 Aug 2015 13:54:00 +0000
Message-ID: <9262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9262
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am running NixOS under ESXi and using the vmware service results in lots of log entries like this one:

```
Aug 15 13:47:18 nixos vmsvc[366]: [ warning] [guestinfo] Failed to get OS info.
Aug 15 13:47:48 nixos vmsvc[366]: [ warning] [vmsvc] HostinfoOSData: Error: no distro file found
```

Here is how Alpine Linux solved it: [discussion](https://bugs.alpinelinux.org/issues/1221) [patch](https://bugs.alpinelinux.org/projects/alpine/repository/revisions/651dae1c8329865d3819df8e81ce29c70ebfdcfa/entry/main/open-vm-tools/0001-lib-misc-Recognize-Alpine-Linux.patch)

I'm not sure if that will work for us because we don't use the LSB key names. I'd be happy with just not the log spam.

I also created vmware/open-vm-tools#33 for what I think would be the correct solution.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9262
