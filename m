From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bazel fails to execute in a project containing a .bazelversion file
Date: Wed, 29 Nov 2023 13:21:53 +0000
Message-ID: <80950.c1831887303@nixpkgs.nixlore.dev>
In-Reply-To: <80950@nixpkgs.nixlore.dev>
References: <80950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80950#issuecomment-1831887303
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'd like to use _bazelisk_ with Nix in a similar way, such that it _replaces_ the _bazel_ executable file. Do you recall there ever being discussion as to whether the _bazelisk_ Nix package should offer the option to behave like the Homebrew package?

No, I don't remember any discussion around this. I mean, on one hand if you manage the Bazel version with nix (e.g. in a `shell.nix`) you don't need bazelisk at all.

On the other hand, nix is flexible and you can define an ad-hoc package yourself, e.g. `nix-shell -p "(writeScriptBin ''bazel'' ''exec \${bazelisk}/bin/bazelisk \"\$@\"'')"` drops you into a nix shell where `bazel` calls `bazelisk`. You could add this to your `shell.nix` or to your nix profile to make it available project locally or globally for your user.
