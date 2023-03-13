From: "zeratax" <zeratax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: etcd not init etcd.pem with services.kubernetes.roles master
Date: Mon, 13 Mar 2023 23:03:00 +0000
Message-ID: <59364.c1467094647@nixpkgs.nixlore.dev>
In-Reply-To: <59364@nixpkgs.nixlore.dev>
References: <59364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59364#issuecomment-1467094647
X-GitHub-Login: zeratax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

so to me the issue seems that `/var/lib/kubernetes/secrets/ca.pem` is empty? maybe this is a race condition? by just copying the file from `/var/lib/cfssl/ca.pem` now it seems to work?

Edit: Seems to require two `nixos-rebuild switch` before all the files are actually there tho
