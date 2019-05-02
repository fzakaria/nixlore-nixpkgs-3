From: "azazel75" <azazel75@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kubernetes control-plane-online won't start... again
Date: Thu, 02 May 2019 21:32:10 +0000
Message-ID: <60687.c488839930@nixpkgs.nixlore.dev>
In-Reply-To: <60687@nixpkgs.nixlore.dev>
References: <60687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60687#issuecomment-488839930
X-GitHub-Login: azazel75
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Digging a little more on this, I found out that while `curl --cacert /var/lib/kubernetes/secrets/ca.pem https://apiserver_fqdn:6443`  doesn't validate the server certificate and outputs the complain I posted before, trying with `wget --ca-certificate=/var/lib/kubernetes/secrets/ca.pem https://apiserver_fqdn:6443` validates it, so I'm trying to figure out if there's the chance that maybe my CA certificates is missing some flags that curl cares about but wget doesn't
