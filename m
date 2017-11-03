From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rambox: build from source
Date: Fri, 03 Nov 2017 00:34:30 +0000
Message-ID: <31137.c341597730@nixpkgs.nixlore.dev>
In-Reply-To: <31137@nixpkgs.nixlore.dev>
References: <31137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31137#issuecomment-341597730
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now I get:

```
building path(s) '/nix/store/shm37242gb6m7nvnjg27a1x83ib6vrcz-node_modules'
building '/nix/store/fx8113433ghsr1y8d8j5j2kid41w1shi-node_modules.drv'...
npm WARN using --force I sure hope you know what you are doing.
added 107 packages in 7.064s
output path '/nix/store/shm37242gb6m7nvnjg27a1x83ib6vrcz-node_modules' has r:sha256 hash '04wmwnjm5010n564gq7l8w1cs411wy3p4hk05a2s63z7waxsaw63' when '0w912a3pmd87rwxi5kq248b2yicissvzyq6iafim6ckvvcvky5xf' was expected
cannot build derivation '/nix/store/249wmafhwzfv5b20j0197scix58bi7sj-rambox-bare-0.5.13.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/9x5fhfxah9iwr6p5r74i5jijghv9irz3-rambox-0.5.13.drv': 1 dependencies couldn't be built
error: build of '/nix/store/9x5fhfxah9iwr6p5r74i5jijghv9irz3-rambox-0.5.13.drv' failed
```

I have uploaded `node-modules` for inspection: https://dl.thalheim.io/wCrMmJa1V6fYMGbzdZ7IUw/node-modules.tar.gz

```console
$ tar --xattrs -czpf node-modules.tar.gz /tmp/nix-build-node_modules.drv-0
```

You can diff it with `diffoscope`
