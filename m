From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/sshd: add ecdsa-sha2-nistp384 host key
Date: Fri, 18 Dec 2026 09:52:33 +0000
Message-ID: <598101.c7836821393@nixpkgs.nixlore.dev>
In-Reply-To: <598101@nixpkgs.nixlore.dev>
References: <598101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598101#issuecomment-7836821393
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> NIST P-384 does not meet the SafeCurves requirements: https://safecurves.cr.yp.to/. That's the curve this PR tries to add, right? If this is the case, do we really want continue with this change?

Yes, it's NIST P-384. While it doesn't meet SafeCurves' criteria, P-384 is widely regarded as sound in practice, and OpenSSH upstream has switched its default generated key to it (with modern clients still preferring `ssh-mldsa44-ed25519` first). With the broader context in the PR description, it makes sense to include it in NixOS's default host keys.
