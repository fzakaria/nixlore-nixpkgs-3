From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/86] systemd: set udev /dev/kvm default mode to 0660
Date: Mon, 10 Aug 2026 17:06:58 +0000
Message-ID: <550583.rc3751676991@nixpkgs.nixlore.dev>
In-Reply-To: <550583@nixpkgs.nixlore.dev>
References: <550583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550583#discussion_r3751676991
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260810170658.8ThX6y1C7OKRRDRLQ91Lm7bEGew14heWu70pvu2jt2g@z>

> diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
> @@ -106,6 +106,8 @@
>  
>  - Support for the legacy U‐Boot image format has been removed from the initrd generators, as it is deprecated upstream and no longer used by any platform in Nixpkgs.
>  
> +- `systemd` default udev rules now sets the mode of `/dev/kvm` to `0660`, requiring the `kvm` group to use KVM

```suggestion
- `systemd` default udev rules now sets the mode of `/dev/kvm` to `0660`, requiring membership in the `kvm` group to use KVM
```
