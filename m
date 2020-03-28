From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] installShellFiles: Enhance installShellCompletion
Date: Sat, 28 Mar 2020 23:01:08 +0000
Message-ID: <83630.c605531005@nixpkgs.nixlore.dev>
In-Reply-To: <83630@nixpkgs.nixlore.dev>
References: <83630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83630#issuecomment-605531005
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#82964 is an example of a PR that could make use of this functionality. That PR has

```bash
    $PSC_PACKAGE --bash-completion-script $PSC_PACKAGE > psc-package.bash
     $PSC_PACKAGE --fish-completion-script $PSC_PACKAGE > psc-package.fish
     $PSC_PACKAGE --zsh-completion-script $PSC_PACKAGE > _psc-package
     installShellCompletion \
       psc-package.{bash,fish} \
       --zsh _psc-package
```

With this enhancement it could be rewritten as

```bash
    installShellCompletion --cmd psc-package \
      --bash --exec "$PSC_PACKAGE --bash-completion-script $PSC_PACKAGE" \
      --fish --exec "$PSC_PACKAGE --fish-completion-script $PSC_PACKAGE" \
      --zsh --exec "$PSC_PACKAGE --zsh-completion-script $PSC_PACKAGE"
```
