From: "calbrecht" <calbrecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/kubernetes: Module refactor
Date: Wed, 13 Feb 2019 14:23:01 +0000
Message-ID: <45670.c463216924@nixpkgs.nixlore.dev>
In-Reply-To: <45670@nixpkgs.nixlore.dev>
References: <45670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45670#issuecomment-463216924
X-GitHub-Login: calbrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On the way to include the metrics-server addon (needs to extend kubernetes api).
Pod of metrics-server keeps crashing because of missing requestheader-client-ca-file.

Documentation suggests a third ca cert (for kubernetes extension api to work).
https://kubernetes.io/docs/tasks/access-kubernetes-api/configure-aggregation-layer/

Now i'm going to refactor the nixos kubernetes module to setup the certificates and keys according to the docs https://kubernetes.io/docs/setup/certificates/ to be able to make more sense of warnings and errors in the logs, as well as to easier find and follow relevant kubernetes documentation.
