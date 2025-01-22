From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: run tests in separate derivation
Date: Wed, 22 Jan 2025 19:49:28 +0000
Message-ID: <26400.c2608130110@nixpkgs.nixlore.dev>
In-Reply-To: <26400@nixpkgs.nixlore.dev>
References: <26400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26400#issuecomment-2608130110
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@doronbehar What if running the tests costs significantly longer than the build itself?

For example, #375853 shows that, after a build-time `doCheck = true`, the build times of the `vigra` library increases by 13 times with parallization and 21 times single-threaded. Although `vigra` is not based on Python, similar phanomanon does exists in Python packages.
