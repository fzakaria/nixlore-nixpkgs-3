From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Hardened compiler flags by default
Date: Sat, 05 Mar 2016 17:48:49 +0000
Message-ID: <12895.c192697921@nixpkgs.nixlore.dev>
In-Reply-To: <12895@nixpkgs.nixlore.dev>
References: <12895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12895#issuecomment-192697921
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I removed the stdenv adapter and instead enable hardening by default in the cc-wrapper. The lists `hardeningDisable` and `hardeningEnable` can be used to toggle hardening flags. The meta flag `all` is available for `hardeningDisable` to disable all hardening. Feedback on this interface would be appreciated. The PR description above has been updated accordingly.

We changed this because adding new environment variables is a bit hacky and breaks overriding hardening flags of derivations. This should work now.
