From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: newbie help/documentation: what to do when switching to the unstable channel in nixos?
Date: Fri, 23 Feb 2018 22:20:50 +0000
Message-ID: <35411.c368155210@nixpkgs.nixlore.dev>
In-Reply-To: <35411@nixpkgs.nixlore.dev>
References: <35411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35411#issuecomment-368155210
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. `autoUpgrade` is optional, you do not really need it to use unstable. See manual for what it does:
    > If enabled, a systemd timer will run nixos-rebuild switch --upgrade once a day.
2. `stateVersion` is again independent. And again, manual will explain:
    > Every once in a while, a new NixOS release may change configuration defaults in a way incompatible with stateful data. For instance, if the default version of PostgreSQL changes, the new version will probably be unable to read your existing databases. To prevent such breakage, you can set the value of this option to the NixOS release with which you want to be compatible. The effect is that NixOS will option defaults corresponding to the specified release (such as using an older version of PostgreSQL).
    
    Latest released stable release is probably a good candidate, if you use `unstable` you will encounter changes like https://github.com/NixOS/nixpkgs/pull/25931 occasionally.

3. `nix-channel` simply takes care of channels, it will not update you configuration. It is [release notes](https://nixos.org/nixos/manual/release-notes.html#sec-release-17.09-incompatibilities) that would tell you to change it

4. Hopefully it is now clear what each setting does.

5. `nixos` channel needs to be available before evaluation (they are used for modules) for that reason, you cannot just declare them in the `configuration.nix` (well you can set `{ nix.nixPath = [ "nixpkgs=foo" ]; }` but the changes are stored to `nix.conf` on rebuild so they will only be available on the next rebuild). If you want to manage the channel manually, usually you clone the https://github.com/NixOS/nixpkgs-channels repo and set the `nixpkgs` to path to the clone.

Ad 5: You can actually use use the channel declaratively inside `configuration.nix` but only for referring to packages, not as a base channel for modules (unless you want to run switch twice):

```nix
let
  unstable =
    let
      cloned = pkgs.fetchFromGitHub {
        owner = "NixOS";
        repo  = "nixpkgs-channels";
        rev = "5402412b97247bcc0d2b693e159d55d114d1327b";
        sha256 = "03qx3iqj58ciwhh8yj44x05558yssiyrzk6ks9cr9807b72v4srp";
      };
    in import cloned { };
in {
  environment.systemPackages = [
    unstable.firefox
  ];
}
```
