From: "ekhh" <ekhh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: amberol: background playback fails
Date: Fri, 25 Dec 2026 06:52:34 +0000
Message-ID: <607132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/607132
X-GitHub-Login: ekhh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225065234.FrrdTwkSPJ9RKksM7ftYcUcsjTmNPp9w2BdtJ4g1uFM@z>

### Nixpkgs version

- Stable (26.11)

### Describe the bug

Amberol does not play music in the background when `Background Playback` is checked. The entry resets itself due and the program terminates if closed. This deviates significantly from the upstream behaviour, which actually defaults to background playback.

### Steps to reproduce

1. Launch Amberol through the CLI.
2. Open any supported music file and check `Main Menu > Background Playback`.
3. Observe the following error:

   <pre><font color="#F5C211">WARN </font> **amberol::application** &gt; Background request denied: Portal request didn&apos;t succeed: Other</pre>
   Accompanied by the following changes for `dconf`:
   ```sh
   /io/bassi/Amberol/background-play
     true
   /io/bassi/Amberol/background-play
     false
   ```
4. Execute
   ```console
   $ systemctl --user status xdg-desktop-portal | grep failed
   ```
   to further observe
   <pre>[...]: <font color="#D7D75F">**EnableAutostart call failed: Autostart not supported (no AppId detected)**</font></pre>

### Minimal reproducer
```console
$ dconf write /io/bassi/Amberol/background-play true && nix-shell -p amberol --run amberol
```
### Expected behaviour

Amberol must run in the background if `Background Playback` is checked.

### Screenshots

_No response_

### Relevant log output

<pre>
<font color="#F5C211">WARN </font> **amberol::application** &gt; Background request denied: Portal request didn&apos;t succeed: Other
[...]: <font color="#D7D75F">**EnableAutostart call failed: Autostart not supported (no AppId detected)**</font>
</pre>

### Additional context

Upstream seems to support only Flatpak builds, and I assume this whole portal issue has something to do with the packaging differences between Nixpkgs and Flatpak.

Currently, I am using this _awful_ workaround with Home Manager:
```nix
{ pkgs, ... }:
{
  services.amberol = {
    enable = true;
    package = pkgs.symlinkJoin {
      name = "amberol-wrapped";
      paths = [
        (pkgs.writeShellScriptBin "amberol" ''
          exec systemd-run --user --scope --slice=app.slice \
            --unit="app-io.bassi.Amberol-$$.scope" \
            -- "${pkgs.lib.getExe pkgs.amberol}" "$@"
        '')
        pkgs.amberol
      ];
      meta = pkgs.amberol.meta;
    };
  };
}
```
I opened this issue considering that the ability to play music in the background is of paramount importance for a music player. Yet I must admit that I do not know how to even go about fixing the package. The workaround (that I understood little of) was constructed from pieces of:
- [KDE CGroup implementations: Launching applications in cgroups manually with systemd-run](https://invent.kde.org/-/snippets/1111#cgroups-manually-with-systemd-run)
- https://github.com/flatpak/xdg-desktop-portal/issues/650
- https://github.com/flatpak/xdg-desktop-portal/issues/579
- https://github.com/flatpak/xdg-desktop-portal/pull/719

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.68, NixOS, 26.11 (Zokor), 26.11.20261223.a70507a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6`
 - nixpkgs: `/nix/store/82wandw13yw8njv7f9sfcv15x42n3al9-source`

### Notify maintainers

@linsui @Aleksanaa @Hythera @getchoo

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/607132
