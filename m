From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport staging-nixos-26.05] nixos/security.wrappers: deny more env vars
Date: Wed, 30 Dec 2026 16:37:32 +0000
Message-ID: <609471.c8227623104@nixpkgs.nixlore.dev>
In-Reply-To: <609471@nixpkgs.nixlore.dev>
References: <609471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609471#issuecomment-8227623104
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261230163732.0u3xLUA5_LqP_PBCr-VDXqUmBKLVzHSPKa5YNC3uOeo@z>

the pythonpath portion might cause breakage here, as we didn't block non-ELF wrappers on 26.05. maybe this should be restricted to output_charset instead of the whole deal, even if it's teeeeechnically true that pythonpath and perl5lib et al. are unsafe
