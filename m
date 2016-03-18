From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Nix daemon: allow setting sshPublicHostKey for buildMachines
Date: Fri, 18 Mar 2016 14:34:29 +0000
Message-ID: <14017.c198388462@nixpkgs.nixlore.dev>
In-Reply-To: <14017@nixpkgs.nixlore.dev>
References: <14017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14017#issuecomment-198388462
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I usually configure

```
  programs.ssh = {
    knownHosts."foo.cryp.to".publicKey = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIObJL16zTudDie5u3Bu0XuC3BVlqeleb/9Ru8pObo9Bf";
    knownHosts."bar.cryp.to".publicKey = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIIF999GR+egNpI67jLR2A0zuyMp2iSVME/oDUNjeqZVa";
  };
```

in `configuration.nix`. Is that not sufficient?
