From: "seh" <seh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bazel fails to execute in a project containing a .bazelversion file
Date: Tue, 28 Nov 2023 16:49:24 +0000
Message-ID: <80950.c1830283127@nixpkgs.nixlore.dev>
In-Reply-To: <80950@nixpkgs.nixlore.dev>
References: <80950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80950#issuecomment-1830283127
X-GitHub-Login: seh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you still reproduce this issue?

Yes, I can:
```
% echo '6.3.2' > .bazelversion
% bazel build //...
ERROR: The project you're trying to build requires Bazel 6.3.2 (specified in /Users/seh/src/my/project/.bazelversion), but it wasn't found in /nix/store/0la06hhgwh7jqv0yia7nss2r6znr1qyk-bazel-6.4.0/bin.

Bazel binaries for all official releases can be downloaded from here:
  https://github.com/bazelbuild/bazel/releases

Please put the downloaded Bazel binary into this location:
  /nix/store/0la06hhgwh7jqv0yia7nss2r6znr1qyk-bazel-6.4.0/bin/bazel-6.3.2-darwin-arm64
```
If instead I write "6.4.0" into the _.bazelversion_ file it works, because that version is already present in Nix's store.

Note that I'm using the "bazel" Nix package, and not the "bazel_6" package as [you had shown](https://github.com/NixOS/nixpkgs/issues/80950#issuecomment-1829473680). You also used _nix run_, as opposed to invoking the _bazel_ program directly.
