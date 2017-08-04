From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NIX_SSL_CERT_FILE with mercurial (hg) on MacOS
Date: Fri, 04 Aug 2017 08:11:58 +0000
Message-ID: <27928.c320186557@nixpkgs.nixlore.dev>
In-Reply-To: <27928@nixpkgs.nixlore.dev>
References: <27928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27928#issuecomment-320186557
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@xpe Looking into it, it seems that mercurial has a `cacert = /etc/ssl/certs/ca-certificates.crt` in https://github.com/NixOS/nixpkgs/blob/11e13306f7084c0b60a62dc5dd6a3cff92d41e79/pkgs/applications/version-management/mercurial/default.nix#L50. That path does not exist on MacOS, so it explains the failure.

Could you  try to add `cacerts = ` in your .hgrc ? Or `cacerts = $NIX_SSL_CERT_FILE` ? Or directly `cacerts =  /Users/xpe/.nix-profile/etc/ssl/certs/ca-bundle.crt` and report what works ?
