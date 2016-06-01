From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Security.framework fails to access keychain on Darwin
Date: Wed, 01 Jun 2016 19:41:38 +0000
Message-ID: <15889.c223102406@nixpkgs.nixlore.dev>
In-Reply-To: <15889@nixpkgs.nixlore.dev>
References: <15889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15889#issuecomment-223102406
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apple has some of their own patches that they apply to OpenSSL and OpenSSH. I'm wondering if one of those being missing is causing the issue. Right now OpenSSL and OpenSSH are built from source but Apple provides some magic patches when they build them. [iOpenSSL](http://opensource.apple.com/source/OpenSSL098/OpenSSL098-59/) and [iOpenSSH](http://opensource.apple.com/source/OpenSSH/OpenSSH-195.10.2/) have some differences from their sources. Specifically this "Trust Evaluation Agent" that Apple has basically bypasses OpenSSL's builtin root certificates. And Apple uses [this patch](http://opensource.apple.com/source/OpenSSL098/OpenSSL098-59/patches/3028241+6497663-OSXROOTCERT.patch) to get it to work.

Could you try running the first two commands that worked before again but this time set "OPENSSL_X509_TEA_DISABLE" to 1? If they don't work now, then we at least know that we need to build in "TEA" support with Libsecurity. It's possible this has nothing to do with that but it's just my hunch that Apple's got some special stuff baked into its version of OpenSSL.
