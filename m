From: "philip-wernersbach" <philip-wernersbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesos: 0.28.2 -> 1.0.1
Date: Mon, 24 Oct 2016 19:12:33 +0000
Message-ID: <19064.c255836517@nixpkgs.nixlore.dev>
In-Reply-To: <19064@nixpkgs.nixlore.dev>
References: <19064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19064#issuecomment-255836517
X-GitHub-Login: philip-wernersbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did just tried to deploy a Redis container on a 3-node Mesos + Marathon cluster, and I get this error:

```
Failed to launch container: Failed to perform 'curl': curl: (77) error setting certificate verify locations: CAfile: /etc/ssl/certs/ca-certificates.crt CApath: none ; Container destroyed while provisioning images
```

Every node is running the latest CentOS 7 release and the latest Nix and Nixpkgs. Looks like somewhere we have a `curl` impurity, `curl` should use the CA certificates supplied by Nix.
