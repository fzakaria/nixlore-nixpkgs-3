From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] curl: Add GnuTLS as an alternative to openSSL
Date: Fri, 12 Aug 2016 13:27:27 +0000
Message-ID: <17694.c239445816@nixpkgs.nixlore.dev>
In-Reply-To: <17694@nixpkgs.nixlore.dev>
References: <17694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17694#issuecomment-239445816
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm fine with including an option for building with gnutls, but not including variants in `all-packages.nix`. That means more work for our build farm, and confusion for users (since `nix-env -qa` will show a bunch of apparently identical curl packages).
