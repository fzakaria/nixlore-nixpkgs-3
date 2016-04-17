From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] sssd: init at 1.13.3
Date: Sun, 17 Apr 2016 03:33:54 +0000
Message-ID: <14697.c210947636@nixpkgs.nixlore.dev>
In-Reply-To: <14697@nixpkgs.nixlore.dev>
References: <14697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14697#issuecomment-210947636
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `ld.so.conf` thing is probably not going to be well received. Instead what could work is to patch `glibc` to search for the NSS modules in say, `/run/nss-modules` and then have a NixOS module to populate that if SSSD is enabled. This is similar to how OpenGL drivers are handled on NixOS.
