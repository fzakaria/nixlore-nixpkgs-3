From: "redfish64" <redfish64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nvidia, Bumblebee, Hybrid Graphics, Nothing Working on NixOS 17.03
Date: Thu, 07 Jun 2018 19:31:57 +0000
Message-ID: <24711.c395538396@nixpkgs.nixlore.dev>
In-Reply-To: <24711@nixpkgs.nixlore.dev>
References: <24711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24711#issuecomment-395538396
X-GitHub-Login: redfish64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI, I had a problem similar to this. "/drv/dri/" wasn't showing up even though the i915 kernel module was installed, and xorg wouldn't start.

The problem is my videocard is rather new, and I had to add the following to configuration.nix to get it to work:

```
  boot.extraModprobeConfig = ''
options i915 alpha_support=1
'';

```

You can tell if you have this same problem, by running journalctl and searching for something like

```
ernel: [drm] The driver support for your hardware in this kernel version is alpha quality
                               See CONFIG_DRM_I915_ALPHA_SUPPORT or i915.alpha_support module parameter
                               to enable support in this kernel version, or check for kernel updates.

```
