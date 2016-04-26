From: "clefru" <clefru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: 2nd factor authentication turns off 1st factor authentication
Date: Tue, 26 Apr 2016 09:49:48 +0000
Message-ID: <14997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14997
X-GitHub-Login: clefru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I did "security.pam.services.sshd.oathAuth = true", the resulting pam file was:

auth sufficient pam_unix.so  likeauth try_first_pass
auth sufficient ${pkgs.oathToolkit}/lib/security/pam_oath.so window=5 usersfile=/etc/users.oath digits=6

which allows me to type a wrong password and make up for it by a correct OTP. I haven't reviewed the resulting PAM file carefully after making that change, and I was taken by surprise by that behavior. I would have expected a more conservative "conjunctive" semantic here, as in "OTP" is required in addition to everything else. 

Justification:
While the other authentication mechanisms surrounding the "auth" directives in 
https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/security/pam.nix#L262
could be argued to have password like qualities and rightfully replace pam_unix.so (pam_ldap, pam_otpw), I would argue that 2nd factor auth methods like xOTP don't have those qualities (2^6^8 for a 8 char password vs 10^6~=2^16 for xOTP). Otherwise, they wouldn't be called 2nd factor :)

Implementation:
Move 2nd factor mechanisms to the top of the auth section and mark them required. Unfortunately that makes all authenticators prompt for 2nd factor first, which is a bit odd. I haven't yet thought about a more complex restructuring of pam.nix.

While at it, we could split up the "pam.text" section into four overridable ones for account/auth/session/password, so that people, that don't agree with my conservative stance and want 2nd factor only, can change their configs easily.
- System: 16.03.616.4ac4b35 (Emu)
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: 16.03.616.4ac4b35

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14997
