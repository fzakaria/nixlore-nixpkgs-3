From: "kyren" <kyren@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Stepmania crashes on startup
Date: Thu, 17 Jan 2019 23:56:24 +0000
Message-ID: <54227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54227
X-GitHub-Login: kyren
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Stepmania crashes on startup with current nixos-unstable and nixos-18.09

### Steps to reproduce

Install stepmania on nixos-18.09 with `nix-shell -p stepmania`, start by typing `stepmania`

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.93, NixOS, 18.09.1922.97e0d53d669 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `""`
 - nixpkgs: `/etc/nixpkgs`

and

 - system: `"x86_64-linux"`
 - host os: `Linux 4.20.2, NixOS, 19.03pre166449.be445a9074f (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2`
 - channels(root): `""`
 - channels(catherine): `""`
 - nixpkgs: `/etc/nixpkgs`

So I tracked this down, and I'm not 100% sure but it may be a miscompilation by gcc7 and gcc8, or gcc7 and gcc8 taking advantage of UB that I'm not seeing.

After investigating this in a debugger, I determined that the crash happens [here](https://github.com/stepmania/stepmania/blob/45e0787a7457c1b9071522463aa902d59ae3a2ee/src/MessageManager.cpp#L211) seemingly accessing `m_Logging`.  `this` is null at the time, but the `!= NULL` check is apparently skipped?  I didn't dig very much deeper than that and I didn't look at the generated assembly or try and figure out what specific gcc bug it might be, if it even is a gcc bug.  I do know that it only happens at `O1` and above, though.  I don't know if this has anything to do with it, but `MessageManager` pointer is being accessed through a global static variable?  I'm really just guessing, but I couldn't find any C++ UB in a cursory look.

If you instead build stepmania with clang with `nix-shell -p 'stepmania.override { stdenv = clangStdenv; }'` and run that, the crash goes away.

It might be worth it to change stepmania to be compiled with clang in nixpkgs?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/54227
