From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixopsUnstable: don't depend on external URLs
Date: Tue, 21 Nov 2017 11:49:28 +0000
Message-ID: <31869.c346003398@nixpkgs.nixlore.dev>
In-Reply-To: <31869@nixpkgs.nixlore.dev>
References: <31869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31869#issuecomment-346003398
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe I can partially answer my own question: hydra separates Nix evaluation from building (i.e. `hydra-evaluator` and `hydra-queue-runner`). When we import from a derivation we perform ~~evaluation during building~~ (this should be: building during evaluation.) and that might be bad for some reason.
