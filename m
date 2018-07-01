From: "benhamad" <benhamad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS GCE: hanging dev-mapper-foo.device for luks encrypted volumes
Date: Sun, 01 Jul 2018 14:03:24 +0000
Message-ID: <42165.c401609019@nixpkgs.nixlore.dev>
In-Reply-To: <42165@nixpkgs.nixlore.dev>
References: <42165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42165#issuecomment-401609019
X-GitHub-Login: benhamad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is probably the same as https://github.com/NixOS/nixops/issues/954. in our case Adding `x-systemd.automount` to fstab entry of the device, solved the issue. Because systemd is no longer waiting for the device to show up (even though, it actually did show up). 
```diff
       fileSystems."/data" = {
         fsType = "xfs";
-        options = [ "noatime" "nodiratime" ];
+        options = [ "noatime" "nodiratime" "x-systemd.automount" ];

```
