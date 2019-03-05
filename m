From: "MasseGuillaume" <MasseGuillaume@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/kubernetes: Module refactor
Date: Tue, 05 Mar 2019 03:09:49 +0000
Message-ID: <45670.c469518805@nixpkgs.nixlore.dev>
In-Reply-To: <45670@nixpkgs.nixlore.dev>
References: <45670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45670#issuecomment-469518805
X-GitHub-Login: MasseGuillaume
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@johanot I got the following to work:

```nix
{ config, pkgs, ... }:

let
  kub = config.services.kubernetes;
  devCert = kub.lib.mkCert {
    name = "gui";
    CN = "kubernetes-cluster-ca";
    fields = {
      O = "system:masters";
    };
    privateKeyOwner = "gui";
  };
  kubeConfig = kub.lib.mkKubeConfig "gui" {
    server = kub.apiserverAddress;
    certFile = devCert.cert;
    keyFile = devCert.key;
  };
in
{
  services = {
    kubernetes = {
      roles = ["master" "node"];
      easyCerts = true;
      masterAddress = "localhost";
      pki.certs = { dev = devCert; };
    };
  }

  programs.zsh = {
    interactiveShellInit = ''
      export KUBECONFIG="${kubeConfig}:$HOME/.kube/config";
    '';
  }
}
```
