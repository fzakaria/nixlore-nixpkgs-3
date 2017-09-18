From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Android_studio_can=E2=80=99t_open_docs_in_external_browser_?= =?utf-8?q?b/c_of_FHSenv?=
Date: Mon, 18 Sep 2017 13:14:18 +0000
Message-ID: <29513.c330215878@nixpkgs.nixlore.dev>
In-Reply-To: <29513@nixpkgs.nixlore.dev>
References: <29513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29513#issuecomment-330215878
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @Profpatsch,

> 1. `PATH` is crippled

Yes, as you said `buildFHSUserEnv` will set it via `export PATH='/run/wrappers/bin:/usr/bin:/usr/sbin'` which might be undesirable, especially when using the terminal of Android Studio. Was this just a note or should we change that? We could e.g. append `/home/xyz/.nix-profile/bin` (`$HOME` is set) and/or `/run/current-system/sw/bin` but AFAIK we can't keep the original `$PATH` without modifying `buildFHSUserEnv`.

> 2. The X server is not visible.

What do you mean by that? `$DISPLAY` and `$XAUTHORITY` should be set and you should therefore be able to start any X11 program (e.g. `/run/current-system/sw/bin/firefox`).

> 3. Chromium cannot access it’s suid wrappers when executed and crashes. This can be validated from the terminal inside Android Studio.

That's actually very interesting...

The Chromium script tries to find the sandbox binary conditionally, e.g.:

```bash
if [ -x "/run/wrappers/bin/__chromium-suid-sandbox" ]
then
  export CHROME_DEVEL_SANDBOX="/run/wrappers/bin/__chromium-suid-sandbox"
else
  export CHROME_DEVEL_SANDBOX="/nix/store/99zn4wyy3q4a8cfhjjs42b40157vb9kp-chromium-60.0.3112.90-sandbox/bin/__chromium-suid-sandbox"
fi
```

And to be honest I've never really thought about the Chromium sandbox which means I've never enabled `security.chromiumSuidSandbox.enable` and `/run/wrappers/bin/__chromium-suid-sandbox` is therefore obviously not present at my system. And of course the binary in the nix-store can't have the suid bit set. But interestingly Chromium launches without any problems outside the FHS chroot environment while it crashes with the following message when executed from the terminal inside Android Studio:
```
[2099:2099:0918/134936.122174:FATAL:setuid_sandbox_host.cc(157)] The SUID sandbox helper binary was found, but is not configured correctly. Rather than run without sandboxing I'm aborting now. You need to make sure that /nix/store/iy2kvj4sq30a89lc15bi7i4s3a77v5c1-chromium-60.0.3112.90-sandbox/bin/__chromium-suid-sandbox is owned by root and has mode 4755.
```
But it can't work in both cases as the mode is always `0555` the only difference is that root is not present inside the FHS env:
```bash
-r-xr-xr-x 1 root root 22784 Jan  1  1970 /nix/store/iy2kvj4sq30a89lc15bi7i4s3a77v5c1-chromium-60.0.3112.90-sandbox/bin/__chromium-suid-sandbox
-r-xr-xr-x 1 nobody nogroup 22784  1. Jan 1970  /nix/store/iy2kvj4sq30a89lc15bi7i4s3a77v5c1-chromium-60.0.3112.90-sandbox/bin/__chromium-suid-sandbox
```
Which might cause the error.

But it seems like the [SUID sandbox is being removed](https://chromium.googlesource.com/chromium/src/+/lkgr/docs/linux_suid_sandbox.md) anyway. And no matter if `security.chromiumSuidSandbox.enable` is set or not **[chrome://sandbox/](chrome://sandbox/)** will display `"You are adequately sandboxed."` and `"SUID Sandbox | No"`. I.e. this seems to be a Chromium issue and we would either need root (probably not desirable, but I've never really dealt with `buildFHSUserEnv`) or a workaround for this "bug".
