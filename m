From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [replace] doesn't replace in rustBuildPackage
Date: Fri, 27 Jan 2017 16:55:05 +0000
Message-ID: <22177.c275714787@nixpkgs.nixlore.dev>
In-Reply-To: <22177@nixpkgs.nixlore.dev>
References: <22177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22177#issuecomment-275714787
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It occurred to me that you could check a couple of additional issues:
1. Verify whether Nix is actually picking up any changes you have made to `Cargo.toml`, or the git checkout in `$project_dir/ring` - sometimes it's easy to forget to do a `git commit`, generate a tarball or whatever is necessary for Nix to pick up the changes.
2. From your description, it wasn't clear to me whether you tried to verify that you could build the package successfully without `rustBuildPackage`. If you can build it by manually doing `cargo fetch` and/or `cargo build`, that is another indication that the problem is not in `rustBuildPackage`.
