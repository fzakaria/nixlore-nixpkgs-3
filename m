From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kubernetes 1.10.5 is unusable, auth is not working
Date: Thu, 12 Jul 2018 22:23:38 +0000
Message-ID: <43395.c404669437@nixpkgs.nixlore.dev>
In-Reply-To: <43395@nixpkgs.nixlore.dev>
References: <43395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43395#issuecomment-404669437
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree with generating certs via cfssl guarded by a flag.

FYI, most k8s installers out there, including [kops](https://github.com/kubernetes/kops) generate SSL certs on install. These certs are not expected to be signed by an official CA, so the self-signed certs just work well. So it might not be as bad as you think, to generate certs for the cluster anyway.
