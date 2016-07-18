From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS: Store SSH fingerprints as part of configuration
Date: Mon, 18 Jul 2016 12:23:56 +0000
Message-ID: <17064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17064
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In order to not suffer from man in the middle attacks, it would be nice to have a feature where you can create a mapping between hosts and SSH fingerprints such that you don't get the question
```
The authenticity of host <x> can't be established.
<snip>
Are you sure you want to continue connecting (yes/no)?
```
Especially when one is using e.g. nixops or similar tooling, it would be possible to have a secure SSH WAN connection between two NixOS systems with zero user-hassle.

The below paragraphs is mostly directed at the designers of SSH:
From a security point of view, there is something to be said to even modifying the complete UI of SSH, since it is now optimized for convenience. SSH could also just ask the user for what he/she thinks the fingerprint should be and if it is different, alert the user. Currently, it's designed to be MITM heaven.

If it had been designed like that initially, automation (like above) would already have been common place, but back in the real world people even blindly trust new keys due to system administrators, who change host keys just because they feel like it.

So, to make this feature a bit more concrete, it would be
```
config.ssh.hostFingerprints = [["foo.acme.org" "some host key fingerprint"]];
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17064
