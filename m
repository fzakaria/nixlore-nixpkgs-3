From: "szlend" <szlend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: user-groups: subGidRanges uses the user name instead of group name when generating /etc/subgid
Date: Tue, 21 Apr 2020 14:31:33 +0000
Message-ID: <85683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85683
X-GitHub-Login: szlend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Since `users.users.<user>.subGidRanges` relates to groups (gid), shouldn't this config option belong to `users.groups.<group>`? The reason this is a problem is because when it's generating `/etc/subgid`, it uses the user name instead of the group name. In most cases this is fine, because usually each system user has it's own corresponding group with the same name. But say you want to remap to a different group, then obviously this won't work.
```
mkSubgidEntry = user: concatStrings (
  map (range: "${user.name}:${toString range.startGid}:${toString range.count}\n")
      user.subGidRanges);
```
**To Reproduce**
This option is not supported
```
users.groups.group1.subGidRanges = [ { startGid = 100000; count = 65536; } ];
```
**Expected behavior**
I would expect this to work and generate the correct /etc/subgid
```
users.groups.group1.subGidRanges = [ { startGid = 100000; count = 65536; } ];
```
```
group1:100000:65536;
```
If you agree with the proposal, I can attempt to fix this myself with some guidance. Though, I'm pretty new to NixOS and I'm not exactly sure if I'm supposed to put any deprecation notices or anything like that.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/85683
