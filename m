From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 18.03 Zero Hydra Failures (generic + x86_64-linux)
Date: Thu, 29 Mar 2018 09:29:14 +0000
Message-ID: <36453.c377178418@nixpkgs.nixlore.dev>
In-Reply-To: <36453@nixpkgs.nixlore.dev>
References: <36453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36453#issuecomment-377178418
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Many regressions in https://hydra.nixos.org/eval/1444338 . Looking for the cause.

Edit: Weird. Tried to bisect this for `mailutils` as an example. Could reproduce the failure initially but it disappeared during the bisect process and is no longer reproducible. Guess this is caused by some underlying implicit dependencies. Looking at what changed between 54c76d597f6e7eac9129b5b6d129e3759f0440aa and 4b148bce243d66b4b0fd572ff4ad40fb743d5260 that might affect `mailutils`, my gut feeling is it could be the openssl update in b6474a3a3b9288bf1bb59142ddfdcce48ae68779 .

Does anyone have an idea on how to analyze this further?  In the meantime, restarting the failed hydra builds may help.
