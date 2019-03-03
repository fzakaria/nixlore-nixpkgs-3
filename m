From: "MasseGuillaume" <MasseGuillaume@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/kubernetes: Module refactor
Date: Sun, 03 Mar 2019 16:29:10 +0000
Message-ID: <45670.c469038822@nixpkgs.nixlore.dev>
In-Reply-To: <45670@nixpkgs.nixlore.dev>
References: <45670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45670#issuecomment-469038822
X-GitHub-Login: MasseGuillaume
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @johanot,

I'm trying to use this PR to set up my developer environment.

I saw in the documentation that it's possible to login as the cluster admin with the key that was generated.
https://github.com/NixOS/nixpkgs/blob/2d20e8c5f2e029606e65d2e480b5d1d961c69f50/nixos/doc/manual/configuration/kubernetes.xml#L114-L125

Would it be possible to add some documentation on how to create cert/key for a user? This is what I got so far:

```nix
{
environment.systemPackages = 
    let
      kub = config.services.kubernetes;
      dev = kub.lib.mkCert {
        name = "gui";
        CN = "gui";
        fields = {
          O = "system:masters";
        };
        privateKeyOwner = "gui";
      };
      kubeConfig = kub.lib.mkKubeConfig "gui" {
        server = kub.apiserverAddress;
        certFile = dev.cert;
        keyFile = dev.key;
      };
      kubectl2 = with pkgs; runCommand "wrap-kubectl" { buildInputs = [ makeWrapper ]; } ''
        mkdir -p $out/bin
        echo "---"
        echo ${dev.cert}
        echo ${dev.key}
        echo "---"
        echo "makeWrapper ${pkgs.kubernetes}/bin/kubectl $out/bin/kubectl --set KUBECONFIG "${kubeConfig}""
        makeWrapper ${pkgs.kubernetes}/bin/kubectl $out/bin/kubectl2 --set KUBECONFIG "${kubeConfig}"
      '';
    in [
    kubectl2
  ]
}
```

However dev.cert and dev.key points to non existing files.

Is this the correct approach ?
