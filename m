From: "y-usuzumi" <y-usuzumi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Support for the desktop protocol is missing in KIO after upgrading to plasma desktop 5.17.5
Date: Mon, 10 Feb 2020 13:31:24 +0000
Message-ID: <79707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79707
X-GitHub-Login: y-usuzumi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Support for several protocols are missing in KIO after upgrading to plasma desktop 5.17.5

**To Reproduce**
Steps to reproduce the behavior:
1. Upgrade with the latest nixos-unstable channel, 
2. Make sure the desktop is configured with the folder view
3. After logging in, an error message is displayed at the center of the screen:

![image](https://user-images.githubusercontent.com/1560189/74153468-a9029b80-4c4b-11ea-8cfe-848263cbc56e.png)


**Expected behavior**
A folder view of the desktop icons should be displayed correctly.

**Additional context**
I think one can reproduce the error with kioclient5:

```
kioclient5 exec desktop:/
```

This will give the same error message:
```
[kj@DCHORUS-LEGION-NIXOS:/]$ env LANG=en_US.UTF-8 kioclient5 exec desktop:/
kf5.kio.core: couldn't create slave: "klauncher said: Unknown protocol 'desktop'.\n"
kf5.kio.widgets: KRun(0x1d2b000) ERROR 173 "Unable to create io-slave. klauncher said: Unknown protocol 'desktop'.\n"
```

**Metadata**
```
[root@DCHORUS-LEGION-NIXOS:~]# nix-shell -p nix-info --run "nix-info -m"
these paths will be fetched (0.25 MiB download, 1.17 MiB unpacked):
  /nix/store/as5612va9alwps1hlggh201iw181md8r-gnumake-4.2.1
  /nix/store/n96k7sq103i2xf9piapszp6pkc0dl2i0-stdenv-linux
copying path '/nix/store/as5612va9alwps1hlggh201iw181md8r-gnumake-4.2.1' from 'https://cache.nixos.org'...
copying path '/nix/store/n96k7sq103i2xf9piapszp6pkc0dl2i0-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.17, NixOS, 20.03pre212208.8130f3c1c2b (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.2`
 - channels(root): `"nixos-20.03pre212208.8130f3c1c2b"`
 - channels(kj): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/79707
