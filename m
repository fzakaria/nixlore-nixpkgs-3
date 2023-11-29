From: "seh" <seh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bazel fails to execute in a project containing a .bazelversion file
Date: Wed, 29 Nov 2023 13:03:55 +0000
Message-ID: <80950.c1831858804@nixpkgs.nixlore.dev>
In-Reply-To: <80950@nixpkgs.nixlore.dev>
References: <80950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80950#issuecomment-1831858804
X-GitHub-Login: seh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I confess that I've been using Bazel as installed via Homebrew on macOS for many years before starting to use Nix this year. When one installs _bazelisk_ with Homebrew, [it sets up a symbolic link from the _bazel_ file to the _bazelisk_ file](https://github.com/Homebrew/homebrew-core/blob/3a8825306d1f7a20e24fc12ac8f89193c2c85ce8/Formula/b/bazelisk.rb#L32). Invoking _bazel_ in that way is really invoking _bazelisk_, which takes care of downloading Bazel versions as you noted.

What I don't understand yet is why _bazelisk_ respects a _.bazeliskrc_ file, but it does not read the _.bazelversion_ file. Perhaps it's sensitive to the name with which it was invoked, and decides that way which of these two control files it should read.

I'd like to use _bazelisk_ with Nix in a similar way, such that it _replaces_ the _bazel_ executable file. Do you recall there ever being discussion as to whether the _bazelisk_ Nix package should offer the option to behave like the Homebrew package?
