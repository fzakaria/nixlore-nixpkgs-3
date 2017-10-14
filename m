From: "coreyoconnor" <coreyoconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Radeon issue with latest kernel?
Date: Sat, 14 Oct 2017 21:31:19 +0000
Message-ID: <30188.c336668879@nixpkgs.nixlore.dev>
In-Reply-To: <30188@nixpkgs.nixlore.dev>
References: <30188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30188#issuecomment-336668879
X-GitHub-Login: coreyoconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also rebuilt with mesa-17.2.2 and have (so far) experienced no issues. Specifically I:

* cherry picked #30196 into nixpkgs 
    * https://github.com/coreyoconnor/nixpkgs/commit/2529bfd2842b29b14722f652ebb46a29efc089d5
* kernel 4.13.6, X driver amdgpu, radeon kernel module is blacklisted
    * https://github.com/coreyoconnor/nix_configs/commit/22f7a1220a358aa7a5fd783903fff5509a750905#diff-d0ce24b8d4c30b2ac179ea7a83715c72

Though with kernel 4.13.6 the playstation controller no longer responds as expected. (udev?). Using kernel 4.9 there are no noticeable issues.
