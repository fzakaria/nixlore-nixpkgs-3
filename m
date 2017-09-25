From: "aneeshusa" <aneeshusa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools: Fix pullImage with sandboxing enabled
Date: Mon, 25 Sep 2017 15:25:25 +0000
Message-ID: <29777.c331916946@nixpkgs.nixlore.dev>
In-Reply-To: <29777@nixpkgs.nixlore.dev>
References: <29777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29777#issuecomment-331916946
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am able to use `pullImage` with sandboxing enabled without disabling certificate validation, and I would prefer to not decrease the security here. You can make the CA list available inside sandbox builders from `nix.conf`, e.g. I have `build-sandbox-paths = /etc/ssl/certs/ca-certificates.crt` in my `nix.conf` (path depends on your distro).

The existing use of `--insecure` for curl is also undesirable IMO, but more understandable as we download via HTTPS from a wide variety of sites and sometimes they have their TLS setups break, so being able to fallback is nice. For `pullImage`, almost all uses are going to hit the default Docker registry, which should not be having HTTPS issues.
