From: "tim-tx" <tim-tx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Support wrapping a file system under LUKS
Date: Thu, 05 Aug 2021 00:48:45 +0000
Message-ID: <54494.c893077424@nixpkgs.nixlore.dev>
In-Reply-To: <54494@nixpkgs.nixlore.dev>
References: <54494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54494#issuecomment-893077424
X-GitHub-Login: tim-tx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure I fully understand the original intent, but what about building an image with some encrypted partition where the passphrase is supplied with [`deployment.keys`](https://nixops.readthedocs.io/en/latest/overview.html#managing-keys)? Then there's no initial password that is known just from looking at the source configuration, and so the LUKS header in the store is not a threat. Or you could use some other strategy from this list: https://nixos.wiki/wiki/Comparison_of_secret_managing_schemes
