From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "Unable to find an etc directory with fstab" upon launching NixOS on EC2
Date: Tue, 07 Nov 2023 21:51:47 +0000
Message-ID: <71770.c1800238988@nixpkgs.nixlore.dev>
In-Reply-To: <71770@nixpkgs.nixlore.dev>
References: <71770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71770#issuecomment-1800238988
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you wanted to use `import-image` and not rely on ebs (as with `import-snapshot`).

You may get aws to stop complaining about the fstab error with:
```
environment.etc.fstab.mode = "0644";
```

By default the fstab will be a symlink to the nix store but aws when it imports images will break the abstraction and make various changes to the image, including changes to the fstab.

But even if you were to fix the fstab issue, you'd get stuck further down the pipe. (it get stuck and operation will never complete).
This is because of https://docs.aws.amazon.com/vm-import/latest/userguide/vmimport-image-import.html#import-modify-vm

AWS also wants to install drivers and change the initrd. Which obviously won't work.
