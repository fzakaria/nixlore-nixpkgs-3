From: "Radvendii" <Radvendii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `who` command not updating (possible libutempter problem)
Date: Sun, 16 Feb 2020 21:31:09 +0000
Message-ID: <80302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80302
X-GitHub-Login: Radvendii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Expected behavior**

When I open a new terminal window, in some terminal emulator, the `who` command will have a new entry showing my logged in on that pseudo-tty (pts/5 or whatever)

**Additional context**

Looking online, I found this answer: https://unix.stackexchange.com/questions/441717/w-command-doesnt-show-all-pseudo-terminal-sessions, which suggests that terminal emulators won't, in general, update the file that `who` reads from, but they can be made to, and specifically that they do so using `libutempter`.

Next I tried several things. 
1. I tried using guake, which is already bundled with utempter. That didn't help. 
1. Next I tried adding libutempter to konsole (the TE I use), using `overrideDerivation`, this didn't help. 
1. I tried running utempter manually, installing it through security.wrappers, as I saw in the `mosh` package, so that it would set the setgid bit. I could then run `utempter` from the command line, but it just always exited with an error, and didn't output anything. There was no usage text or help text or anything. I looked up online the right arguments to pass it and this didn't help. It sitll just returned error.

this is how I installed it:
```
  security.wrappers = {
    utempter = {
      source = "${pkgs.libutempter}/lib/utempter/utempter";
      owner = "nobody";
      group = "utmp";
      setuid = false;
      setgid = true;
    };
  };
```

**Metadata**

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.91, NixOS, 20.03pre206632.b0bbacb5213 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.1`
 - channels(root): `"nixos-20.03pre206632.b0bbacb5213"`
 - channels(qolen): `"nixos-20.03pre202088.e89b21504f3"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: libutempter, konsole, guake
# a list of nixos modules affected by the problem
module: 
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/80302
