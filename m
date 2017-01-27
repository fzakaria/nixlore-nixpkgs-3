From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [replace] doesn't replace in rustBuildPackage
Date: Fri, 27 Jan 2017 16:41:58 +0000
Message-ID: <22177.c275711306@nixpkgs.nixlore.dev>
In-Reply-To: <22177@nixpkgs.nixlore.dev>
References: <22177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22177#issuecomment-275711306
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is not a bug in `rustBuildPackage`, but rather in your `Cargo.toml` or in `cargo`.

Are you sure you are specifying the version inside the `[replace]` section correctly?

You can check if the version is correct with `cargo pkgid ring`.

If you specified the version correctly, you can try instead to put the output of `cargo pkgid ring` as the package version to replace inside the `[replace]` section (as an `https://` link). This should work and get rid of the warning, according to https://github.com/servo/servo/issues/14688.

Alternatively, and this may require a lot more work, you can try to either switch to the unstable branch of nixpkgs/NixOS, or to backport all the Rust-related changes in the unstable branch to your own local git checkout of the stable branch.

I have done the latter some time ago and I was able to successfully build the package as you specified in your "steps to reproduce" section (although, I had to add a `default.nix` file, add quotes around `ring:0.6.2`, and I also had to bump `ring` to version `0.6.3`, because `cargo` insisted I use that version, for some reason).
