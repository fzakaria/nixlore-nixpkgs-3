From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Improvements to the NixOS Hardened Profile
Date: Sat, 04 Apr 2020 11:07:06 +0000
Message-ID: <73763.c609012347@nixpkgs.nixlore.dev>
In-Reply-To: <73763@nixpkgs.nixlore.dev>
References: <73763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73763#issuecomment-609012347
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just found this, I think it would have been better to allow user namespaces rather than disabling sandboxing.
Ever since we switched to the hardened profile, we use `boot.kernel.sysctl."user.max_user_namespaces" = 512;` which sounds a lot less frightening than disabling a sandbox.
