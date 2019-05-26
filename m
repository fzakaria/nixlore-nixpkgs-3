From: "michaelpj" <michaelpj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `fprintd` fails to start if `/var/lib/fprint` doesn't exist
Date: Sun, 26 May 2019 12:38:02 +0000
Message-ID: <62082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62082
X-GitHub-Login: michaelpj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
```
● fprintd.service - Fingerprint Authentication Daemon                                                                                                                                                                                 
   Loaded: loaded (/nix/store/ypvxva9bkk8b4g09r0jilzjkqd292yw2-fprintd-thinkpad-0.8.1/lib/systemd/system/fprintd.service; linked; vendor preset: enabled)                                                                             
   Active: failed (Result: exit-code) since Sun 2019-05-26 13:29:11 BST; 7s ago                                                                                                                                                       
     Docs: man:fprintd(1)                                                                                                                                                                                                             
  Process: 20686 ExecStart=/nix/store/ypvxva9bkk8b4g09r0jilzjkqd292yw2-fprintd-thinkpad-0.8.1/libexec/fprintd (code=exited, status=226/NAMESPACE)                                                                                     
 Main PID: 20686 (code=exited, status=226/NAMESPACE)                                                                                                                                                                                  
                                                                                                                                                                                                                                      
May 26 13:29:11 clipper systemd[1]: Starting Fingerprint Authentication Daemon...                                                                                                                                                     
May 26 13:29:11 clipper systemd[20686]: fprintd.service: Failed to set up mount namespacing: No such file or directory                                                                                                                
May 26 13:29:11 clipper systemd[20686]: fprintd.service: Failed at step NAMESPACE spawning /nix/store/ypvxva9bkk8b4g09r0jilzjkqd292yw2-fprintd-thinkpad-0.8.1/libexec/fprintd: No such file or directory                              
May 26 13:29:11 clipper systemd[1]: fprintd.service: Main process exited, code=exited, status=226/NAMESPACE                                                                                                                           
May 26 13:29:11 clipper systemd[1]: fprintd.service: Failed with result 'exit-code'.                                                                                                                                                  
May 26 13:29:11 clipper systemd[1]: Failed to start Fingerprint Authentication Daemon.                                                                                                                                                
```

Creating `/var/lib/fprint` fixes this.


### Steps to reproduce

Remove `/var/lib/fprint` and restart `fprintd`.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.45, NixOS, 19.09pre180814.28b4f7b6ace (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(michael): `""`
 - channels(root): `"nixos-19.09pre180814.28b4f7b6ace, nixos-hardware"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/62082
