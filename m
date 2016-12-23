From: "aneeshusa" <aneeshusa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: broken package: salt
Date: Fri, 23 Dec 2016 06:34:41 +0000
Message-ID: <20458.c268946838@nixpkgs.nixlore.dev>
In-Reply-To: <20458@nixpkgs.nixlore.dev>
References: <20458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20458#issuecomment-268946838
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried the version you mentioned first (`/nix/store/6qpf35hsvaz7mwb0ybhzyfg955kv5x7l-salt-2016.3.3/bin/salt`) and that also seemed to work for me, so no reproduction on my side yet. I did want to note in the meantime that I did have to patch OpenSSL loading in Salt to get it working, which it looks like may be part of the problem: see [the patch](https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/admin/salt/fix-libcrypto-loading.patch).
