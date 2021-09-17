From: "esselius" <esselius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: open-vm-tools: Shared folders not working
Date: Fri, 17 Sep 2021 13:30:30 +0000
Message-ID: <46529.c921799130@nixpkgs.nixlore.dev>
In-Reply-To: <46529@nixpkgs.nixlore.dev>
References: <46529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46529#issuecomment-921799130
X-GitHub-Login: esselius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I made this overlay patch and it seems to work! :)

```nix
(final: prev: {
  open-vm-tools = prev.open-vm-tools.overrideAttrs (old: {
    postPatch = old.postPatch + ''
      sed -i 's,/usr/bin/,/run/current-system/sw/bin/,g' services/plugins/vix/foundryToolsDaemon.c 
      sed -i 's,/usr/bin/,/run/current-system/sw/bin/,g' vmhgfs-fuse/config.c
    '';
  });
})
```

I use it in my repo [nix-flakebox](https://github.com/esselius/nix-flakebox) to make vagrant boxes with flake nixos configurations.
