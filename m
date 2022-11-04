From: "yajo" <yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kubernetes support is missing some documentation
Date: Fri, 04 Nov 2022 09:07:52 +0000
Message-ID: <39327.c1303148880@nixpkgs.nixlore.dev>
In-Reply-To: <39327@nixpkgs.nixlore.dev>
References: <39327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39327#issuecomment-1303148880
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Go to https://search.nixos.org/packages?channel=22.05&from=0&size=50&sort=relevance&type=packages&query=helmplugins and see that there are no results. However, there are a bunch of plugins available.

In https://nixos.org/manual/nixpkgs/stable/ there are no docs about how to create a plugin-ed helm.

This works, but there's no way to discover it unless you read the code:

```nix
      overlays.helm = final: prev: {
        kubernetes-helm-wrapped = final.wrapHelm prev.kubernetes-helm {
          plugins = with final.kubernetes-helmPlugins; [
            helm-diff
          ];
        };
      };
```

@moduon MT-1503 https://github.com/NixOS/nixos-search/issues/560
