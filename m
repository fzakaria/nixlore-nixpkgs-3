From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: set SSL_CERT_FILE only if it isn't already
Date: Mon, 21 Mar 2016 09:27:59 +0000
Message-ID: <13445.c199190972@nixpkgs.nixlore.dev>
In-Reply-To: <13445@nixpkgs.nixlore.dev>
References: <13445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13445#issuecomment-199190972
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I probably don't fully understand the advantages of setting `SSL_CERT_FILE=/no-cert-file.crt`. It seems to be of no use if one builds with sandboxing and only little use when building without it. Note that it breaks https in nix-shell, and people tend to expect that to work, at least without `--pure`.
