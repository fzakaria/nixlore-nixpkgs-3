From: "peteryuu" <peteryuu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kubernetes control-plane-online won't start... again
Date: Sun, 26 May 2019 04:23:57 +0000
Message-ID: <60687.c495967663@nixpkgs.nixlore.dev>
In-Reply-To: <60687@nixpkgs.nixlore.dev>
References: <60687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60687#issuecomment-495967663
X-GitHub-Login: peteryuu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even with this fix (much appreciated), there seems to be a syntax error in the script. I have no idea what in the script is wrong.

`May 26 00:20:33 nixos 0lbwlqirr9mq539vj267dvrr7ffzsv97-unit-script-kube-control-plane-online-pre-start[15663]: /nix/store/0lbwlqirr9mq539vj267dvrr7ffzsv97-unit-script-kube-control-plane-online-pre-start: line 5: syntax error near unexpected token 'done'`

Here's the script contents:
```sh
#! /nix/store/x0mlaj4z4ciycaycfwc36l1932mwywfj-bash-4.4-p23/bin/bash -e
until curl -k -Ssf https://127.0.0.1:6443/healthz; do
echo curl -k -Ssf https://127.0.0.1:6443/healthz: exit status $?
sleep 3
done
```
