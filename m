From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gfortran fails to build
Date: Sat, 10 Mar 2018 16:57:51 +0000
Message-ID: <36754.c372044766@nixpkgs.nixlore.dev>
In-Reply-To: <36754@nixpkgs.nixlore.dev>
References: <36754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36754#issuecomment-372044766
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails for me as well on NixOS 17.09 with nixStable2 build host. As an experiment I ran `patchShebangs` over the whole gcc tree which fixed things for me. Could it be the feature-limited sandbox `/bin/sh` on 17.09 triggering an issue again? Also doesn't explain why the same is working on Hydra...

Actually - checking again now it looks like `patchShebangs` on just the configure script is sufficient to at least start the build.
