From: "sirn" <sirn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Security.framework fails to access keychain on Darwin
Date: Wed, 01 Jun 2016 20:39:14 +0000
Message-ID: <15889.c223117489@nixpkgs.nixlore.dev>
In-Reply-To: <15889@nixpkgs.nixlore.dev>
References: <15889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15889#issuecomment-223117489
X-GitHub-Login: sirn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer I tried `env OPENSSL_X509_TEA_DISABLE=1 ./DarwinSecurityHandshake` but no luck. Still the same error. I'll take a look at the patch later.

On the other hand, seeing Nix-built binaries works when running `sudo` reminds me of Xhyve where it couldn't access vmnet.framework due to the binary not being codesigned (but `sudo` can circumvent that), though the `codesign -vvv` output of the system's one and Nix's one looks the same. @zimbatm suggested me to run `dtruss` in #15029 (I think we should move the discussion here) and I'm in middle of understanding what it is doing.

The main difference between Nix-built, Nix-and-sudo and the native build I have found so far is that native build and Nix-and-sudo tries to access `mds` files in `/private/var/db/mds/system/` while the Nix-built one did not. I'll continue to investigate. 

Interesting enough, in the syslog there is `confstr on _CS_DARWIN_USER_CACHE_DIR returned an error.` message, which could be tracked down to [MDSSession.cpp](https://opensource.apple.com/source/Security/Security-55471/libsecurity_mds/lib/MDSSession.cpp). Hmm.
