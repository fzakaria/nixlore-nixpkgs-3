From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fetchFromGitHub: add goPackagePath similar to meta.homepage
Date: Thu, 01 Nov 2018 16:02:39 +0000
Message-ID: <49595.c435090184@nixpkgs.nixlore.dev>
In-Reply-To: <49595@nixpkgs.nixlore.dev>
References: <49595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49595#issuecomment-435090184
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

P. S. There are only a few packages that _wouldn't_ be able to use this:

```
ag --nix -l . ./pkgs | xargs grep --files-with-match "buildGoPackage" | xargs grep --files-without-match "goPackagePath = \"github.com" | xargs rg '\s*goPackagePath = "(.*)";' --replace='$1' --no-filename | sort
bosun.org
browsh
code.cloudfoundry.org/cli
code.gitea.io/gitea
gitlab.com/esr/loccount
gitlab.com/gitlab-org/gitaly
gitlab.com/gitlab-org/gitlab-runner
gitlab.com/meutraa/mm
git.tuxfamily.org/boohu/boohu.git
git.zx2c4.com/wireguard-go
golang.org/x/tools
go.mozilla.org/sops
gopkg.in/Netflix-Skunkworks/go-jira.v1
hecate
https://github.com/asciimoo/wuzz
k8s.io/heapster
k8s.io/helm
k8s.io/kops
k8s.io/minikube
k8s.io/minikube
miniflux.app
mynewt.apache.org/newt
ngrok
pkg.deepin.io/dde/api
pkg.deepin.io/dde/daemon
rsc.io/2fa
sigs.k8s.io/kind
sigs.k8s.io/kustomize
```
