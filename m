From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: keras.weights: init at 2018-08-06
Date: Mon, 19 Nov 2018 07:20:04 +0000
Message-ID: <50679.c439794294@nixpkgs.nixlore.dev>
In-Reply-To: <50679@nixpkgs.nixlore.dev>
References: <50679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50679#issuecomment-439794294
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed that if I use the store path as just a symlink to the downloaded source. Then if someone downstream places the derivation in their `buildInputs` it fails with an error:

```
bash: source: /nix/store/caw8gg9xk4m34pmj4ywx36mgl377wkj1-resnet50-2018-08-06: cannot execute binary file
```

You can use it normally by referring to the derivation in your environment variables however.
