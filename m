From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Kernel config: use PREEMPT_VOLUNTARY
Date: Thu, 13 Jun 2019 13:29:02 +0000
Message-ID: <61162.c501702996@nixpkgs.nixlore.dev>
In-Reply-To: <61162@nixpkgs.nixlore.dev>
References: <61162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61162#issuecomment-501702996
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@digitalsignalperson the main reason for applying it only to aarch64 was to minimise the amount of changes to the extent that nothing even gets rebuilt on x86_64. I'd suggest setting `CONFIG_PREEMPT_VOLUNTARY` to `lib.mkForce no` for musnix, and stick to the upstream default in nixpkgs itself.
