From: "GovanifY" <GovanifY@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: firefox fails to load libEGL.so using i965
Date: Sat, 18 Jan 2020 21:40:18 +0000
Message-ID: <77995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77995
X-GitHub-Login: GovanifY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
firefox fails to load libEGL with the following error code: Failed to load EGL library: FEATURE_FAILURE_EGL_LOAD_3.
The GPU is still detected in `about:support` but all WebRender/webGL related technologies are disabled. chromium seems to work fine, along with vainfo and glxinfo.
This happens both on the wayland and X11 backend(I use wayland by default).

Unlike https://github.com/NixOS/nixpkgs/issues/46939 firefox is actually installed globally and the issue still occurs.
**To Reproduce**
Steps to reproduce the behavior:
Launch firefox on an i965 machine with libEGL; I assume that would be enough to reproduce.

**Expected behavior**
firefox being able to not run at 5fps.

**Additional context**
```
➜  ~ MOZ_ENABLE_WAYLAND=0 firefox                      
Attempting load of libEGL.so                                
Crash Annotation GraphicsCriticalError: |[0][GFX1-]: Failed to load EGL library: FEATURE_FAILURE_EGL_LOAD_3 (t=0.211357) [GFX1-]: Failed to load EGL library: FEATURE_FAILURE_EGL_LOAD_3                                                                                         
Crash Annotation GraphicsCriticalError: |[0][GFX1-]: Failed to load EGL library: FEATURE_FAILURE_EGL_LOAD_3 (t=0.211357) |[1][GFX1-]: Failed to load EGL library: FEATURE_FAILURE_EGL_LOAD_3 (t=0.211472) [GFX1-]: Failed to load EGL library: FEATURE_FAILURE_EGL_LOAD_3        
Crash Annotation GraphicsCriticalError: |[0][GFX1-]: Failed to load EGL library: FEATURE_FAILURE_EGL_LOAD_3 (t=0.211357) |[1][GFX1-]: Failed to load EGL library: FEATURE_FAILURE_EGL_LOAD_3 (t=0.211472) |[2][GFX1-]: Failed to load EGL library: FEATURE_FAILURE_EGL_LOAD_3 (t=
0.441724) [GFX1-]: Failed to load EGL library: FEATURE_FAILURE_EGL_LOAD_3                                                               
Crash Annotation GraphicsCriticalError: |[0][GFX1-]: Failed to load EGL library: FEATURE_FAILURE_EGL_LOAD_3 (t=0.211357) |[1][GFX1-]: Failed to load EGL library: FEATURE_FAILURE_EGL_LOAD_3 (t=0.211472) |[2][GFX1-]: Failed to load EGL library: FEATURE_FAILURE_EGL_LOAD_3 (t=
0.441724) |[3][GFX1-]: Failed to get shared GL context (t=0.441754) [GFX1-]: Failed to get shared GL context                            
Crash Annotation GraphicsCriticalError: |[0][GFX1-]: Failed to load EGL library: FEATURE_FAILURE_EGL_LOAD_3 (t=0.211357) |[1][GFX1-]: Failed to load EGL library: FEATURE_FAILURE_EGL_LOAD_3 (t=0.211472) |[2][GFX1-]: Failed to load EGL library: FEATURE_FAILURE_EGL_LOAD_3 (t=
0.441724) |[3][GFX1-]: Failed to get shared GL context (t=0.441754) |[4][GFX1-]: Failed to load EGL library: FEATURE_FAILURE_EGL_LOAD_3 (t=0.441843) [GFX1-]: Failed to load EGL library: FEATURE_FAILURE_EGL_LOAD_3
Crash Annotation GraphicsCriticalError: |[0][GFX1-]: Failed to load EGL library: FEATURE_FAILURE_EGL_LOAD_3 (t=0.211357) |[1][GFX1-]: Failed to load EGL library: FEATURE_FAILURE_EGL_LOAD_3 (t=0.211472) |[2][GFX1-]: Failed to load EGL library: FEATURE_FAILURE_EGL_LOAD_3 (t=
0.441724) |[3][GFX1-]: Failed to get shared GL context (t=0.441754) |[4][GFX1-]: Failed to load EGL library: FEATURE_FAILURE_EGL_LOAD_3 (t=0.441843) |[5][GFX1-]: Failed to load EGL library 3! (t=0.441982) [GFX1-]: Failed to load EGL library 3!
Crash Annotation GraphicsCriticalError: |[0][GFX1-]: Failed to load EGL library: FEATURE_FAILURE_EGL_LOAD_3 (t=0.211357) |[1][GFX1-]: Failed to load EGL library: FEATURE_FAILURE_EGL_LOAD_3 (t=0.211472) |[2][GFX1-]: Failed to load EGL library: FEATURE_FAILURE_EGL_LOAD_3 (t=
0.441724) |[3][GFX1-]: Failed to get shared GL context (t=0.441754) |[4][GFX1-]: Failed to load EGL library: FEATURE_FAILURE_EGL_LOAD_3 (t=0.441843) |[5][GFX1-]: Failed to load EGL library 3! (t=0.441982) |[6][GFX1-]: Failed GL context creation for WebRender: 0 (t=0.441993
) [GFX1-]: Failed GL context creation for WebRender: 0              
Crash Annotation GraphicsCriticalError: |[0][GFX1-]: Failed to load EGL library: FEATURE_FAILURE_EGL_LOAD_3 (t=0.211357) |[1][GFX1-]: Failed to load EGL library: FEATURE_FAILURE_EGL_LOAD_3 (t=0.211472) |[2][GFX1-]: Failed to load EGL library: FEATURE_FAILURE_EGL_LOAD_3 (t=
0.441724) |[3][GFX1-]: Failed to get shared GL context (t=0.441754) |[4][GFX1-]: Failed to load EGL library: FEATURE_FAILURE_EGL_LOAD_3 (t=0.441843) |[5][GFX1-]: Failed to load EGL library 3! (t=0.441982) |[6][GFX1-]: Failed GL context creation for WebRender: 0 (t=0.441993
) |[7][GFX1-]: Failed to connect WebRenderBridgeChild. (t=0.442038) [GFX1-]: Failed to connect WebRenderBridgeChild.                    
Crash Annotation GraphicsCriticalError: |[0][GFX1-]: Failed to load EGL library: FEATURE_FAILURE_EGL_LOAD_3 (t=0.211357) |[1][GFX1-]: Failed to load EGL library: FEATURE_FAILURE_EGL_LOAD_3 (t=0.211472) |[2][GFX1-]: Failed to load EGL library: FEATURE_FAILURE_EGL_LOAD_3 (t=
0.441724) |[3][GFX1-]: Failed to get shared GL context (t=0.441754) |[4][GFX1-]: Failed to load EGL library: FEATURE_FAILURE_EGL_LOAD_3 (t=0.441843) |[5][GFX1-]: Failed to load EGL library 3! (t=0.441982) |[6][GFX1-]: Failed GL context creation for WebRender: 0 (t=0.441993
) |[7][GFX1-]: Failed to connect WebRenderBridgeChild. (t=0.442038) |[8][GFX1-]: Failed to load EGL library 3! (t=0.442234) [GFX1-]: Failed to load EGL library 3!
Crash Annotation GraphicsCriticalError: |[0][GFX1-]: Failed to load EGL library: FEATURE_FAILURE_EGL_LOAD_3 (t=0.211357) |[1][GFX1-]: Failed to load EGL library: FEATURE_FAILURE_EGL_LOAD_3 (t=0.211472) |[2][GFX1-]: Failed to load EGL library: FEATURE_FAILURE_EGL_LOAD_3 (t=
0.441724) |[3][GFX1-]: Failed to get shared GL context (t=0.441754) |[4][GFX1-]: Failed to load EGL library: FEATURE_FAILURE_EGL_LOAD_3 (t=0.441843) |[5][GFX1-]: Failed to load EGL library 3! (t=0.441982) |[6][GFX1-]: Failed GL context creation for WebRender: 0 (t=0.441993
) |[7][GFX1-]: Failed to connect WebRenderBridgeChild. (t=0.442038) |[8][GFX1-]: Failed to load EGL library 3! (t=0.442234) |[9][GFX1-]: [OPENGL] Failed to init compositor with reason: FEATURE_FAILURE_OPENGL_CREATE_CONTEXT (t=0.442254) [GFX1-]: [OPENGL] Failed to init comp
ositor with reason: FEATURE_FAILURE_OPENGL_CREATE_CONTEXT           
Crash Annotation GraphicsCriticalError: |[0][GFX1-]: Failed to load EGL library: FEATURE_FAILURE_EGL_LOAD_3 (t=0.211357) |[1][GFX1-]: Failed to load EGL library: FEATURE_FAILURE_EGL_LOAD_3 (t=0.211472) |[2][GFX1-]: Failed to load EGL library: FEATURE_FAILURE_EGL_LOAD_3 (t=
0.441724) |[3][GFX1-]: Failed to get shared GL context (t=0.441754) |[4][GFX1-]: Failed to load EGL library: FEATURE_FAILURE_EGL_LOAD_3 (t=0.441843) |[5][GFX1-]: Failed to load EGL library 3! (t=0.441982) |[6][GFX1-]: Failed GL context creation for WebRender: 0 (t=0.441993
) |[7][GFX1-]: Failed to connect WebRenderBridgeChild. (t=0.442038) |[8][GFX1-]: Failed to load EGL library 3! (t=0.442234) |[9][GFX1-]: [OPENGL] Failed to init compositor with reason: FEATURE_FAILURE_OPENGL_CREATE_CONTEXT (t=0.442254) |[10][GFX1-]: Failed to load EGL libr
ary 3! (t=1.3744) [GFX1-]: Failed to load EGL library 3!            
Crash Annotation GraphicsCriticalError: |[0][GFX1-]: Failed to load EGL library: FEATURE_FAILURE_EGL_LOAD_3 (t=0.211357) |[1][GFX1-]: Failed to load EGL library: FEATURE_FAILURE_EGL_LOAD_3 (t=0.211472) |[2][GFX1-]: Failed to load EGL library: FEATURE_FAILURE_EGL_LOAD_3 (t=
0.441724) |[3][GFX1-]: Failed to get shared GL context (t=0.441754) |[4][GFX1-]: Failed to load EGL library: FEATURE_FAILURE_EGL_LOAD_3 (t=0.441843) |[5][GFX1-]: Failed to load EGL library 3! (t=0.441982) |[6][GFX1-]: Failed GL context creation for WebRender: 0 (t=0.441993
) |[7][GFX1-]: Failed to connect WebRenderBridgeChild. (t=0.442038) |[8][GFX1-]: Failed to load EGL library 3! (t=0.442234) |[9][GFX1-]: [OPENGL] Failed to init compositor with reason: FEATURE_FAILURE_OPENGL_CREATE_CONTEXT (t=0.442254) |[10][GFX1-]: Failed to load EGL libr
ary 3! (t=1.3744) |[11][GFX1-]: [OPENGL] Failed to init compositor with reason: FEATURE_FAILURE_OPENGL_CREATE_CONTEXT (t=1.37445) [GFX1-]: [OPENGL] Failed to init compositor with reason: FEATURE_FAILURE_OPENGL_CREATE_CONTEXT
```
**Metadata**
➜  ~ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.96-hardened, NixOS, 20.03pre209574.2628f20267d (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.2`
 - channels(govanify): `"home-manager, nixpkgs-19.09.1861.eb65d1dae62"`
 - channels(root): `"nixos-hardware, nixos-20.03pre209574.2628f20267d"`
 - nixpkgs: `/home/govanify/.nix-defexpr/channels/nixpkgs`


Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: firefox
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/77995
