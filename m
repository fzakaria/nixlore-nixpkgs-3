From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Please, fix a patch in KeePass-2.45 so the package would able to build
Date: Wed, 27 May 2020 01:22:52 +0000
Message-ID: <88999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88999
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Upgrade reporting that a patch for KeePass-2.45 is malformed.

```fish
sudo -i nixos-rebuild switch --upgrade

...

unpacking source archive /nix/store/nr5iq1pdlr6ic9nv4hdgry0s12f034qz-KeePass-2.45-Source.zip
source root is .
setting SOURCE_DATE_EPOCH to timestamp 1590540982 of file ./.attr-0
warning: file ./.attr-0 may be generated; SOURCE_DATE_EPOCH may be non-deterministic
patching sources
applying patch /nix/store/4rlva4587sjvya7krd11sd0ryf5x8wla-fix-paths.patch
patching file KeePass/Native/NativeMethods.Unix.cs
patching file KeePass/UI/UISystemFonts.cs
patching file KeePass/Util/AppLocator.cs
patching file KeePass/Util/ClipboardUtil.Unix.cs
patching file KeePassLib/Native/ClipboardU.cs
patching file KeePassLib/Native/NativeLib.cs
patching file KeePassLib/Utility/MonoWorkarounds.cs
patching file KeePass/Forms/MainForm.cs
patch: **** malformed patch at line 23:                                 m_pluginManager.AddMenuItems(PluginMenuType.Main, tsicM, tsiPrevM);


```

So you can choose all your keys and passwords, or a software update.

**To Reproduce**

Steps to reproduce the behavior:

```
# derivation.nix

let

  keepass-with-plugins = pkgs.keepass.override {
      plugins = [
        pkgs.keepass-keeagent
        pkgs.keepass-keepassrpc
      ];
  };

in {
  environment.systemPackages = with pkgs; [

    keepass-with-plugins

};

```

```

# Configurations

  environment.sessionVariables = {
    SSH_AUTH_SOCK = "\"$XDG_RUNTIME_DIR\"/keepass-ssh-agent.socket";
  };

```

**Expected behavior**

Patch working normally

**Notify maintainers**

@wnklmnn - recently updated the KeePass and a patch in #88157
@joncojonathan as the most recent maintainer

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.20, NixOS, 20.09pre214209.f098b0dd2cd (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.3`
 - channels(root): `"nixos-20.09pre226148.0f5ce2fac0c, unstable-20.09pre226148.0f5ce2fac0c, stable-19.09.2503.2efedf8fc74, nixpkgs-20.09pre226586.571212eb839"`
 - channels(pyro): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/88999
