From: "yajo" <yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/openssh: default to post-quantum key exchange and ECDSA host keys
Date: Mon, 21 Dec 2026 13:20:31 +0000
Message-ID: <602306.c7913384299@nixpkgs.nixlore.dev>
In-Reply-To: <602306@nixpkgs.nixlore.dev>
References: <602306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602306#issuecomment-7913384299
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks everyone for the feedback. I reshaped the PR to follow it:

- **Key exchange now, host keys later.** The Ed25519 host key removal and the `nix-builder` profile key change are out of this PR. They are parked on a branch of my fork (`pqc-host-keys-full`) until `ssh-mldsa87-p384` reaches a stable OpenSSH, so we do not make people generate a throwaway host key, as @numinit suggested. That also answers @Ma27's concern about the fallout of changing the host key, since encrypting machine secrets against it is common, and @leona-ya's unease about being the first distro to drop it.
- **Docs examples** still stop recommending Ed25519 and classical-only key exchanges. Text only, no behaviour change.
- **Backport**: I can open a 26.11 PR with the key exchange change alone. @Ma27, do you consider that a backport candidate?

Also, FYI: `nixosTests.ssh-audit` is already red on master. ssh-audit 3.9.0 flags `ecdsa-sha2-nistp384` as `[fail]`, and that host key was added to the defaults recently. It is not caused by this PR, but it is worth a separate fix.
