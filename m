From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: elm-format fails to install alongside elm (darwin)
Date: Wed, 19 Dec 2018 01:53:22 +0000
Message-ID: <52118.c448440645@nixpkgs.nixlore.dev>
In-Reply-To: <52118@nixpkgs.nixlore.dev>
References: <52118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52118#issuecomment-448440645
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this must be darwin-specific; I have these packages happily coexisting alongside each other in `environment.systemPackages` on NixOS:

```
$ ls -l /run/current-system/sw/bin/elm*
lrwxrwxrwx 6 root root 62 Dec 31  1969 /run/current-system/sw/bin/elm -> /nix/store/cnl19cwicwlgnzf4fsprvs6z3rlfizmj-elm-0.19.0/bin/elm
lrwxrwxrwx 6 root root 75 Dec 31  1969 /run/current-system/sw/bin/elm-format -> /nix/store/v5dgvj1zms6h4yssg55mh3cvhlrwxpcd-elm-format-0.8.1/bin/elm-format
```
