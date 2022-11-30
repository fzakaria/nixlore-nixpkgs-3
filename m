From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RescueTime doesn't work due to SSL CA certificates
Date: Wed, 30 Nov 2022 19:37:29 +0000
Message-ID: <18314.c1332651818@nixpkgs.nixlore.dev>
In-Reply-To: <18314@nixpkgs.nixlore.dev>
References: <18314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18314#issuecomment-1332651818
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be a problem that only affects Nix on non-NixOS.

We probably just need to wrap the executable to point `SSL_CERT_FILE` at `cacert`.
