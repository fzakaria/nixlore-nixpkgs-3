From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] update ngrok
Date: Mon, 15 Sep 2014 21:53:58 +0000
Message-ID: <4103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4103
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@iElectric Here you go :)

Generated via:

``` bash
go2nix --until auto --rev b7d5571aa7f12ac304b8f8286b855cc64dd9bab8 --tags release --pkg github.com/inconshreveable/ngrok --out-nix deps.nix
```

**Question:** The `go-bindata` tool, as I understand it, takes the assets and generates go code embedding the resources. Is there any reason to still invoke `cp -R assets $out`? @iElectric, could you perhaps test this without that line? (I've never used ngrok...)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/4103
base-commit: 0bfd27535f7f646dcb99963ad05bd93eb0c55b03
