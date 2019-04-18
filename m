From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: etcd not init etcd.pem with services.kubernetes.roles master
Date: Thu, 18 Apr 2019 09:52:56 +0000
Message-ID: <59364.c484432701@nixpkgs.nixlore.dev>
In-Reply-To: <59364@nixpkgs.nixlore.dev>
References: <59364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59364#issuecomment-484432701
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zarelit that it's not happening on `18.09` is expected. We moved to mandatory pki in `19.03` (https://nixos.org/nixos/manual/index.html#sec-kubernetes)

However, this config _should_ work because  `"master"`  should imply `easyCerts = true` and bootstrap the certificates automatically.
