From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] sssd: init at 1.13.3
Date: Thu, 21 Apr 2016 09:20:00 +0000
Message-ID: <14697.c212826663@nixpkgs.nixlore.dev>
In-Reply-To: <14697@nixpkgs.nixlore.dev>
References: <14697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14697#issuecomment-212826663
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also note that `$NIX_PROFILES` is empty during build, at least when using sandboxing, and anyway, you can't anticipate user home locations during build, if that's what you intended. There is `$NIX_STORE` variable, so I suppose `$NIX_STORE/../var/nix/profiles` could be used, but searching such potentially large folders for libraries is bound to lead to problems.
