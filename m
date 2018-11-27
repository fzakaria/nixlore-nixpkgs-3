From: "ldesgoui" <ldesgoui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [Question] Using AMDVLK on NixOS? (Does it even matter?)
Date: Tue, 27 Nov 2018 16:49:31 +0000
Message-ID: <51123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51123
X-GitHub-Login: ldesgoui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello,

I recently started playing around with the Vulkan API, everything seems to work fine but it seems that I am using RADV isntead of AMDVLK, the earlier popping such messages:
`WARNING: radv is not a conformant vulkan implementation, testing use only.`
Does that mean I should try to get AMDVLK working ? How does one achieve that on NixOS?

My NixOS options related to AMD:

    services.xserver.videoDrivers = [ "amdgpu" ];
    boot.kernelParams = [
      "radeon.si_support=0"
      "amdgpu.si_support=1"
      "radeon.cik_support=0"
      "amdgpu.cik_support=1"
    ];

## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.2, NixOS, 19.03pre159472.80738ed9dc0 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-19.03pre159472.80738ed9dc0"`
 - channels(ldesgoui): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/51123
