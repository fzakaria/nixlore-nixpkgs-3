From: "lschuermann" <lschuermann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tpm2: init
Date: Wed, 30 Oct 2019 10:41:18 +0000
Message-ID: <72029.c547839205@nixpkgs.nixlore.dev>
In-Reply-To: <72029@nixpkgs.nixlore.dev>
References: <72029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72029#issuecomment-547839205
X-GitHub-Login: lschuermann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Extending my points above:

- `tss{User,Group}`: Actually, considering the udev rules, the files `/dev/tpm{[0-9],rm[0-9]}` will be owned by the user / group respectively. I have an application which would like exclusive ownership of the `/dev/tpm[0-9]` device, and as such I'd change the `tssUser` option to the application's user. I could hack my way around this, or even run the application as `tss` (not knowing what other implications that'll have), but changing device ownership appears to be the cleanest solution. Also, this way, other services could rely on the configured user/group. If you are still not convinced, I will remove the options. This implies, that with a hard-coded user and group, there must be a way to disable setting the udev rules.
- `applyUdevRules`: As clearly stated above the `udevRules` function, these are taken from the `tpm2-tss` package. Without going too much into detail, a TPM has limited resources, and the `/dev/tpm[0-9]` provides a vastly unmanaged interface to the TPM. As an exclusive owner of this file, you'd have full control and responsibility over resource management of the TPM. It therefore doesn't make sense to use groups here, so the group will be `root`. The `/dev/tpmrm[0-9]` is a resource manager implemented in the kernel. While not having full control, multiple application can simultaneously use the device without blocking each other. As this new (AFAIK kernel 4.x) device is not always supported, the userspace resource manager (using DBus as transport) should still be provided.
- `setEnvironmentVariables`: Each application may implement this differently, but most try to automatically detect the device to use. On my system, most try to use the `/dev/tpm0` device, although they don't have the required permissions. When using the userspace resource manager, and having only one TPM, this option provides an override for some TPM applications. It helps me, likely helps others, but should be opt-in as it is opinionated.
