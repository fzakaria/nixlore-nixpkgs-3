From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium is not built on unstable or master
Date: Mon, 21 Mar 2016 15:00:38 +0000
Message-ID: <14034.c199327195@nixpkgs.nixlore.dev>
In-Reply-To: <14034@nixpkgs.nixlore.dev>
References: <14034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14034#issuecomment-199327195
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, this is because since NixOS/hydra@4151be7e69957d22af712dd5410b5ad8aa3a2289 the output size of build steps is configurable and before 4f981b4f84707a63904410bb3e2b88621db03e8e the source tree was split up into several derivations, which exceeded the maximum output size at the official Hydra.

So this should be fixed in [`release-15.09`](https://hydra.nixos.org/jobset/nixos/release-15.09/jobs-tab?filter=nixpkgs.chromium), [`release-16.03`](https://hydra.nixos.org/jobset/nixos/release-16.03/jobs-tab?filter=nixpkgs.chromium) and [`master`](https://hydra.nixos.org/jobset/nixos/trunk-combined/jobs-tab?filter=nixpkgs.chromium).
