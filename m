From: "johanot" <johanot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kubernetes 1.10.5 is unusable, auth is not working
Date: Fri, 13 Jul 2018 07:30:40 +0000
Message-ID: <43395.c404751009@nixpkgs.nixlore.dev>
In-Reply-To: <43395@nixpkgs.nixlore.dev>
References: <43395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43395#issuecomment-404751009
X-GitHub-Login: johanot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am well aware how kops, kubeadm etc. do things. But I still think that it is important to have the discussion. There are too many insecure clusters out there do to a certain level of cargo culting. :) But I also agree that a flag like `easyCertSetup` is nice to have by default for dev purposes. 

I will work on some kind of k8s/cfssl symbiosis during the upcoming week. Most likely stealing from the kubernetes nixos-test setup, which already utilizes cfssl for tls-bootstrapping..

We are gonna have a lot of module changes anyway related to the k8s v1.11 upgrade.

And we are probably going to have this discussion again as Kubernetes internal TLS-bootstrapping matures. :)
