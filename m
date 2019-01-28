From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-specific overrides in bazel 0.21 broke java compilation
Date: Mon, 28 Jan 2019 09:24:45 +0000
Message-ID: <54289.c458053048@nixpkgs.nixlore.dev>
In-Reply-To: <54289@nixpkgs.nixlore.dev>
References: <54289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54289#issuecomment-458053048
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added the option to the list of existing options and removed the change `default_java_toolchain.bzl`, the build works fine, but the tests try to use the jdk9 options again, so they don’t pick up the .bazelrc stuff I guess.
