From: "neirenoir" <neirenoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Firejail drops OpenGL support
Date: Mon, 04 Feb 2019 10:46:24 +0000
Message-ID: <55191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55191
X-GitHub-Login: neirenoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
When Firefox is run from within Firejail, even with the --noprofile flag, it drops WebGL support.

### Steps to reproduce
1. Run `firejail --noprofile {path-to-your-firefox-nixstore-folder}/bin/firefox`
2. Go to any WebGL-using site. I use https://threejs.org/examples/#webgl_interactive_voxelpainter
3. Receive an error message

According to the issue I opened in the firejail repo (netblue30/firejail#2351), this problem is not affecting others, so I am going to assume it is due to the way NixOS handles some things.

### Extra information
When running Firefox from a console, it spews the following:
```
* Refused to create native OpenGL context because of blacklist entry: 
* Exhausted GL driver options.
JavaScript warning: https://threejs.org/build/three.js, line 22284: Error: WebGL warning: getContext: Disallowing antialiased backbuffers due to blacklisting.
JavaScript warning: https://threejs.org/build/three.js, line 22284: Error: WebGL warning: <SetDimensions>: Refused to create native OpenGL context because of blacklist entry: 
JavaScript warning: https://threejs.org/build/three.js, line 22284: Error: WebGL warning: <SetDimensions>: Failed to create WebGL context: WebGL creation failed: 
```
I have double checked my Firefox settings and all seems clear. WebGL is enabled, the gfx.blacklist option that's often mentioned does not even exist anymore (or at least on my build), tried force-enabling WebGL with webgl.force-enable, but it just refuses to run. It just works whenever I run Firefox without Firejail, so I know it can run just well.

@SkewedZeppelin mentioned --noprofile applies minimal restrictions, such as process namespacing. Could it be related to this?

## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.15, NixOS, 19.03pre167858.f2a1a4e93be (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2`
 - channels(root): `"nixos-19.03pre167858.f2a1a4e93be"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
 - firejail version 0.9.56
 - Firefox version aniwhere from 64 to 65 (tested)
 - Mesa 18.3.1, amdgpu. Probably not specific to this since I have tested on a nouveau machine and the result is the same.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/55191
