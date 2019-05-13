From: "q3k" <q3k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kubernetes: control-plane-online-pre-start failed
Date: Mon, 13 May 2019 22:46:55 +0000
Message-ID: <60358.c492014064@nixpkgs.nixlore.dev>
In-Reply-To: <60358@nixpkgs.nixlore.dev>
References: <60358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60358#issuecomment-492014064
X-GitHub-Login: q3k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is, from what I can tell, still broken in at least two ways:
 - if you specify `cfg.apiserver.advertiseAddress` (which is supposed to be an IP address, not a name or address:port tuple), the curled URL is portless (eg. ends up being `https://ip/healthz`)
 - curl is called without the proper client side certificates or CA bundle
