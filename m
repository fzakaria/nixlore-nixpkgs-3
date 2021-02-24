From: "ccressent" <ccressent@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to mount nfs shares as user in dolphin using KDE
Date: Wed, 24 Feb 2021 19:35:27 +0000
Message-ID: <24913.c785321963@nixpkgs.nixlore.dev>
In-Reply-To: <24913@nixpkgs.nixlore.dev>
References: <24913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24913#issuecomment-785321963
X-GitHub-Login: ccressent
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dschrempf 
`mount.nfs` is a different binary than `mount` and `umount` and is provided by `pkgs.nfs-utils`. You might want to add this to your configuration:

```
  security.wrappers."mount.nfs".source = "${pkgs.nfs-utils.out}/bin/mount.nfs";
```
