From: "emanueleperuffo" <emanueleperuffo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nautilus: all files in sftp mountpoint are application/octet-stream
Date: Wed, 02 Oct 2019 09:27:05 +0000
Message-ID: <70236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70236
X-GitHub-Login: emanueleperuffo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I'm running NixOS 19.09.
All files inside sftp mountpoints in nautilus have content-type application/octet-stream.
This way, all files have the same icon, and I always need to right-click 'Open With Another Application'.
It's been like this for about 2 releases of NixOS.
I've tried with a fresh installation of NixOS 19.03 in VirtualBox and the issue is there as well.

Dolphin instead shows the files with the correct content-type.
Nautilus on Ubuntu shows the files with the correct content-type as well.

**To Reproduce**
Steps to reproduce the behavior:
1. Open Nautilus
2. Click 'Other Locations'
3. Enter an sftp:// location
4. Find some file with a known type (PDF, PNG, JPG, ...etc) in the new mounted filesystem
5. Right-click on the file and select Properties
6. File type is Program (application/octet-stream)

**Expected behavior**
We should see the proper content-type and not the type application/octet-stream (which is the fallback type for unknown content types)

**Screenshots**
![Screenshot from 2019-10-02 11-14-02](https://user-images.githubusercontent.com/5085029/66033363-685d7d80-e507-11e9-9a1f-fb71729311c5.png)

**Additional context**
Add any other context about the problem here.

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.3.1, NixOS, 19.09beta521.7a3083fef83 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - channels(manu): `""`
 - channels(root): `"nixos-19.09beta521.7a3083fef83, nixos-hardware"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/70236
