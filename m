From: "danderson" <danderson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: TZDIR not set in gnome3 session
Date: Mon, 04 May 2020 07:05:37 +0000
Message-ID: <86730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86730
X-GitHub-Login: danderson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

I'm on NixOS 20.03. The displayed time in my Gnome on Wayland session was wrong, both in the GUI bar and in all terminals launched within the session:

```
> date
Mon 04 May 2020 06:45:02 AM America
```

Compare to in a TTY login session:

```
> date
Sun 03 May 2020 11:45:23 PM PDT
```

Thanks to @multun and friends on #nixos, we tracked it down to my gnome session having the TZ envvar set, but not TZDATA:

```
> printenv | grep TZ
TZ=America/Los_Angeles
```

vs. in a TTY session:

```
> printenv | grep TZ
TZDIR=/etc/zoneinfo
TZ=America/Los_Angeles
```

With only TZ set, glibc ignores /etc/localtime and tries to load timezone data from the glibc store path. This fails because the glibc derivation doesn't include timezone data:

`openat(AT_FDCWD, "/nix/store/6m2k8kx8h216jlx9dg3lp4m90bz05yck-glibc-2.30/share/zoneinfo/America/Los_Angeles", O_RDONLY|O_CLOEXEC) = -1 ENOENT (No such file or directory)`

Compare to where /etc/zoneinfo points to: `/nix/store/0mpmbpxhads74gchcs5nwxsl2im66g9a-tzdata-2019c/share/zoneinfo`

TZDATA is normally set through /etc/set-environment, invoked by /etc/profile. The displayed time is correct in GDM, and only becomes incorrect when the gnome session itself starts. So, either session startup isn't populating the environment correctly, or gnome is clearing TZDATA on startup somehow.

Note that this only manifests if you set TZ explicitly in your env, like I do in my shell configuration (I set it to get consistent time display on machines I ssh into). If TZ is unset, glibc defaults to /etc/localtime, which results in correct behavior. The weirdness in Gnome only triggers because I explicitly set TZ, _and_ TZDATA is not set.

This bug is related to #65415 . In that bug the request was to burn a correct default for TZDATA into glibc, to avoid reliance on the TZDATA envvar. I've just discovered a weird way to trigger the bad behavior :).

**To Reproduce**

1. Install Gnome on Wayland
2. Log in
3. Open a terminal
4. `export TZ=America/Los_Angeles`
5. `date` shows UTC time with the bogus "America" timezone.

**Expected behavior**

Gnome should keep TZDATA set in the session, to be consistent with the rest of NixOS.

cc @jtojnar and @worldofpeace, resident Gnome experts according to IRC.

**Metadata**

```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.35, NixOS, 20.03.1619.ab3adfe1c76 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.4`
 - channels(root): `"nixos-20.03.1619.ab3adfe1c76, nixos-hardware"`
 - channels(dave): `"home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/86730
