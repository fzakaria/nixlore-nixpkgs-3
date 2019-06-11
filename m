From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sshd: fixes validation for cross-compilation
Date: Tue, 11 Jun 2019 19:44:39 +0000
Message-ID: <62853.c500994920@nixpkgs.nixlore.dev>
In-Reply-To: <62853@nixpkgs.nixlore.dev>
References: <62853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62853#issuecomment-500994920
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The splicing that makes `nativeBuildInputs` do the trick only works with `callPackage`, so it isn't available here.

I too would just unconditionally do `pkgs.buildPackages.openssh`----is that that important to customize the build-time dependency? Otherwise one can make a `config.programs.ssh-for-build`.
