From: "happyalu" <happyalu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to mount nfs shares as user in dolphin using KDE
Date: Wed, 01 Dec 2021 03:46:02 +0000
Message-ID: <24913.c983258129@nixpkgs.nixlore.dev>
In-Reply-To: <24913@nixpkgs.nixlore.dev>
References: <24913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24913#issuecomment-983258129
X-GitHub-Login: happyalu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While updating to 21.11, got an error: `error: The option 'security.wrappers.mount.nfs.owner' is used but not defined.`.

Had to explicitly set the fields to get it to work:

```
  security.wrappers."mount.nfs" = {
    setuid = true;
    owner = "root";
    group = "root";
    source = "${pkgs.nfs-utils.out}/bin/mount.nfs";
  };
```
