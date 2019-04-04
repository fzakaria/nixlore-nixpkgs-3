From: "duckfullstop" <duckfullstop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/kubernetes: Module refactor
Date: Thu, 04 Apr 2019 15:20:45 +0000
Message-ID: <45670.c479942397@nixpkgs.nixlore.dev>
In-Reply-To: <45670@nixpkgs.nixlore.dev>
References: <45670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45670#issuecomment-479942397
X-GitHub-Login: duckfullstop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would it be possible to implement a better way of configuring kube-addon-manager without having to create kubeconfig ourselves if not using easyCert?

I'm talking about [pki.nix#238](https://github.com/NixOS/nixpkgs/pull/45670/files#diff-8d468cb36655335308a8eb4c3999b59aR238) (unmodified in master) - from what I can see, unless easyCert is in control of certificates, I have no choice but to call `services.kubernetes.lib.mkKubeConfig` myself with my own certificate paths.

Maybe bring kubeconfig generation into the configuration inside `services.kubernetes.addonManager.*`, ala the other modules? (i.e `services.kubernetes.addonManager.keyFile`, etc.)

I could be missing something obvious here, so I'm fine with being proved blind!
