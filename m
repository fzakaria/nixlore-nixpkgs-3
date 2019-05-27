From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS-specific systemd patch makes tmpfiles.d unreliable
Date: Mon, 27 May 2019 23:38:50 +0000
Message-ID: <47550.c496321103@nixpkgs.nixlore.dev>
In-Reply-To: <47550@nixpkgs.nixlore.dev>
References: <47550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47550#issuecomment-496321103
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This could be resolved with the work on #61321.

The workarounds added for `nixops send-keys` is a hack. With #61321 and adding the mount option `_netdev` to the crypto volumes provide the same feature level. Problem there is that (currently) without `_netdev` the system will fail to mount the `local-fs.target`.

The nixops configuration I used to verify this on 19.03 and my systemd v242 PR is the following:

```nix
{
  server = {
    deployment.targetEnv = "libvirtd";
    fileSystems."/secret" = {
      device = "/dev/mapper/secretdisk";
      options = [ "_netdev" ];
    };
    deployment.autoLuks = {
      secretdisk = {
        device = "/dev/vda";
        passphrase = "foobar";
        autoFormat = true;
      };
    };
  };
}
```
(I had to manually add the volume via virt-manager)

See also https://github.com/NixOS/nixpkgs/pull/56265#issuecomment-491636865 for a related discussion (cc @flokli).
