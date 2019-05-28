From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix pkgs.biber for Darwin (alt)
Date: Tue, 28 May 2019 14:49:42 +0000
Message-ID: <62156.c496550060@nixpkgs.nixlore.dev>
In-Reply-To: <62156@nixpkgs.nixlore.dev>
References: <62156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62156#issuecomment-496550060
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am not very happy with bloating `buildPerlModule`/`buildPerlPackage` in order to fix less than 0.1% of its use cases. Those could be addressed either in `buildPerlProgram` or just by adding single line (`wrapProgram` or `patchShebangs`) in the derivation's `postInstall`.

I don't understand how introducing `buildPerlProgram` is going to help reducing the bloat here. You want to move shebang patching out from builder.sh? If yes, then I think that this is an orthogonal problem. It is not introduced by this PR, the code for patching shebangs is already in the builder.

The single line in `postInstall` would be needed for 0.1% of packages which may be, say, 10 to 20 of identical lines across nixpkgs. I thought this was the reason why we are trying to refactor this into an option for the builder.
