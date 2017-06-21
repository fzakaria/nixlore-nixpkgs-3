From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Mitigate Stack Clash
Date: Wed, 21 Jun 2017 21:42:32 +0000
Message-ID: <26750.c310213658@nixpkgs.nixlore.dev>
In-Reply-To: <26750@nixpkgs.nixlore.dev>
References: <26750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26750#issuecomment-310213658
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@volth The patch does not apply cleanly on 4.4. I decided to only patch the default kernels for 17.03 and master for now. You can take a shot at it if you want. :)

@grahamc The stackcheck hardening could potentially break software. Debian only updated the 3 mentioned packages. The fix in the kernel also mitigates the problem for all userspace applications without stackcheck hardening. Debian doesn't add `-fstack-check` to their build flags so this should be safe for 17.03 for the time being. If you feel we should backport this, I'm not strictly against it. Just thought it would make sense. :)
