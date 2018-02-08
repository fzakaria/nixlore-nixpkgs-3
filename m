From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] init: kubectl at 1.7.9 (alias for kubernetes with only kubectl component)
Date: Thu, 08 Feb 2018 21:56:56 +0000
Message-ID: <34126.c364261977@nixpkgs.nixlore.dev>
In-Reply-To: <34126@nixpkgs.nixlore.dev>
References: <34126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34126#issuecomment-364261977
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Combined with this and I am happy: 😄 
```nix
  nixpkgs.config.packageOverrides = super: let self = super.pkgs; in {
    kubernetes = (super.kubernetes.override { components = [ "cmd/kubectl" ]; }).overrideAttrs (oldAttrs: {
      version = "1.9.2";
      name = "kubectl-1.9.2";
      src = pkgs.fetchFromGitHub {
        owner = "kubernetes";
        repo = "kubernetes";
        rev = "v1.9.2";
        sha256 = "0yf9k08ngplqb5xwipyfp25nlb19ykh05b7l9qcvybczihdkv6p2";
      };
    });
  };
```
