From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Security Update: pythonPackages.moinmoin: 1.9.9 -> 1.9.10
Date: Wed, 17 Oct 2018 18:12:20 +0000
Message-ID: <48589.c430732280@nixpkgs.nixlore.dev>
In-Reply-To: <48589@nixpkgs.nixlore.dev>
References: <48589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48589#issuecomment-430732280
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tests fail because the `werkzeug` library can't be imported during the tests. `werkzeug` is in `checkInput` though, which should *allow exactly this*.

Could somebody explain to me please how it's possible that OfBorg runs the tests even if `doCheck` is not explicitly set to `true`? Also, is there a way to enable tests ad-hoc for a single package when building? Did not detect this as *my computer was just not running the tests*, but instead gives the same output as the darwin and aarch64 builds. So whereever doCheck is activated, it's probably only done for `x86_64-linux`.

It's strange though that while `doCheck` is not specifiied, there's the patch and `checkInputs` to make them work in theory.
