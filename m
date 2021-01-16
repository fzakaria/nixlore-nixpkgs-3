From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libgit2: 0.27.8 -> 0.28.4
Date: Sat, 16 Jan 2021 17:55:56 +0000
Message-ID: <72544.c761606023@nixpkgs.nixlore.dev>
In-Reply-To: <72544@nixpkgs.nixlore.dev>
References: <72544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72544#issuecomment-761606023
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess it's expected, but for posterity I also found that I need to add `SSL_CERT_FILE = "${cacert}/etc/ssl/certs/ca-bundle.crt";` to an expression for a package that uses pygit2 in order to get the tests running on ubuntu in CI. They ran fine on macOS without it (presumably the macOS sandbox allows this to work?)
