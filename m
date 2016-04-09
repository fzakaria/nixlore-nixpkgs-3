From: "kamilchm" <kamilchm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGoPackage: we don't need to build vendored packages
Date: Sat, 09 Apr 2016 12:23:01 +0000
Message-ID: <14493.c207782612@nixpkgs.nixlore.dev>
In-Reply-To: <14493@nixpkgs.nixlore.dev>
References: <14493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14493#issuecomment-207782612
X-GitHub-Login: kamilchm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have changed it while I was trying to build Consul -> https://github.com/hashicorp/consul/tree/master/vendor
https://github.com/hashicorp/consul/issues/1835
We don't need to build all vendored tree because they can contain optional dependcies and if they are not it will be used by `GO15VENDOREXPERIMENT` (set as default in Go 1.6) anyway.
