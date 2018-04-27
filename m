From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minikube: Add the kvm2 driver
Date: Fri, 27 Apr 2018 13:48:17 +0000
Message-ID: <39438.c384975271@nixpkgs.nixlore.dev>
In-Reply-To: <39438@nixpkgs.nixlore.dev>
References: <39438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39438#issuecomment-384975271
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, that strange because for me and Hydra a dependency of minikube cannot be build:
```
$ git log -n1 --oneline 
c24a7f1ada6 (HEAD -> pr-39438) minikube: Add the kvm2 driver

$ nix-instantiate -A minikube.all | tail -n1 | xargs nix-store -qR | grep kubernetes
warning: you did not specify '--add-root'; the result might be removed by the garbage collector
/nix/store/ap9adnrvrmd04fvl3ia5is2z4x8nrbsr-kubernetes-1.9.1.drv
```
This derivation is failing on Hydra https://hydra.nixos.org/build/73254958#tabs-summary.

Can you rebase onto master?

(note I don't know which nixpkgs commit ofborg is checking out...)
