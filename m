From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Packaging gdm
Date: Mon, 18 Aug 2014 12:14:24 +0000
Message-ID: <3655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3655
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lethalman this is a report regarding your branch https://github.com/lethalman/nixpkgs/tree/gdm.

I managed to install gdm and use it as my default display manager. This worked fine. Even Super+L locked the screen properly! Now, I've had a couple of issues. I'm creating this issue here as I can't open it on your particular fork.

There are several warnings in journald that look very suspicious to a guy on #gnome:

```
$ journalctl -e
[...]
gnome-session[1737]: .gnome-session-wrapped[1737]: WARNING: Could not get session id for session. Check that logind is properly installed and pam_systemd is getting used at login.
[...]
gnome-session[1737]: GLib-GIO-Message: Using the 'memory' GSettings backend.  Your settings will not be saved or shared with other applications.
[...]
```

It looks like `displayManager.desktopManagerHandlesLidAndPower` needs to be disabled because it conflicts with how gnome 3.12 handles lid:

```
$ systemd-inhibit
[...] 
     Who: /nix/store/ysh8mjhvm3hmmx9f5qzlgs18f7fqgcpr-xsession gnome3 (UID 1000/cassou, PID 1958/systemd-inhibit)
    What: handle-power-key:handle-lid-switch
     Why: Unknown reason
    Mode: block
```

From the same guy on #gnome: "gnome 3.10 handles the lid itself, but 3.12 depends on logind to do so."

Now, gdm refuses to start, I always get a black screen. I can open ttys though. Even when I set the option `desktopManagerHandlesLidAndPower` back to `true`, gdm refuses to start. I think this problem started when I ran `nixos-rebuild --upgrade`.
@lethalman this is a report regarding your branch https://github.com/lethalman/nixpkgs/tree/gdm.

I managed to install gdm and use it as my default display manager. This worked fine. Even Super+L locked the screen properly! Now, I've had a couple of issues. I'm creating this issue here as I can't open it on your particular fork.

There are several warnings in journald that look very suspicious to a guy on #gnome:

```
$ journalctl -e
[...]
gnome-session[1737]: .gnome-session-wrapped[1737]: WARNING: Could not get session id for session. Check that logind is properly installed and pam_systemd is getting used at login.
[...]
gnome-session[1737]: GLib-GIO-Message: Using the 'memory' GSettings backend.  Your settings will not be saved or shared with other applications.
[...]
```

It looks like `displayManager.desktopManagerHandlesLidAndPower` needs to be disabled because it conflicts with how gnome 3.12 handles lid:

```
$ systemd-inhibit
[...] 
     Who: /nix/store/ysh8mjhvm3hmmx9f5qzlgs18f7fqgcpr-xsession gnome3 (UID 1000/cassou, PID 1958/systemd-inhibit)
    What: handle-power-key:handle-lid-switch
     Why: Unknown reason
    Mode: block
```

From the same guy on #gnome: "gnome 3.10 handles the lid itself, but 3.12 depends on logind to do so."

Now, gdm refuses to start, I always get a black screen. I can open ttys though.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/3655
