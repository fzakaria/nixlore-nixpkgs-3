From: "robinp" <robinp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-specific overrides in bazel 0.21 broke java compilation
Date: Sat, 26 Jan 2019 22:52:13 +0000
Message-ID: <54289.c457872933@nixpkgs.nixlore.dev>
In-Reply-To: <54289@nixpkgs.nixlore.dev>
References: <54289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54289#issuecomment-457872933
X-GitHub-Login: robinp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Profpatsch it shouldn't replace it. You can keep the `host_javabase`, and then specify `host_java_toolchain` to the `jdk8` one. The latter change replaces the need for the manual override hack of the `JVM` setting (which will in turn break other toolchains).
