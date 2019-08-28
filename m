From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_fwupd:_1.2.8_=E2=86=92_1.2.10?=
Date: Wed, 28 Aug 2019 15:07:52 +0000
Message-ID: <67625.c525788428@nixpkgs.nixlore.dev>
In-Reply-To: <67625@nixpkgs.nixlore.dev>
References: <67625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67625#issuecomment-525788428
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue with the missing PolKit files in the installed tests:

```
Running test: fwupd/fwupdmgr.test
Getting the list of remotes...
PolicyKit files are missing, see https://github.com/hughsie/fwupd/wiki/PolicyKit-files-are-missing
FAIL: fwupd/fwupdmgr.test (Child process exited with code 1)
```

is that fwupd now checks for presence of the polkit actions on the system:

https://github.com/fwupd/fwupd/blob/80e02dfe21068125399b8a8cb5cb870b59ccb58c/src/fu-util.c#L2196-L2206

The path is obtained from pkg-config:

https://github.com/fwupd/fwupd/blob/80e02dfe21068125399b8a8cb5cb870b59ccb58c/src/fu-common.c#L1038-L1043

https://github.com/fwupd/fwupd/blob/80e02dfe21068125399b8a8cb5cb870b59ccb58c/meson.build#L166-L170

so we will override it with a environment variable.

It will not affect the installation, since `install_dir` paths are hard-coded:

https://github.com/fwupd/fwupd/blob/80e02dfe21068125399b8a8cb5cb870b59ccb58c/policy/meson.build#L10
