From: "waldheinz" <waldheinz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Debug symbols not available despite following manual
Date: Thu, 04 Feb 2021 05:58:56 +0000
Message-ID: <51872.c773052812@nixpkgs.nixlore.dev>
In-Reply-To: <51872@nixpkgs.nixlore.dev>
References: <51872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51872#issuecomment-773052812
X-GitHub-Login: waldheinz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the problem is that `environment.enableDebugInfo` pulls in debug info only for packages that are directly listed in `environment.systemPackages`, not their dependencies.

So having `separateDebugInfo = true` on a lib causes the `debug` output to be built, but because nobody lists a lib in `systemPackages`, the `enableDebugInfo` flag does not cause that output to be pulled in. Listing a lib in `systemPackages` causes the debug info to be available. I just verified this for another lib because I did not want to wait for `qt` to compile.

Following the code through `debug-info.nix`, `system-path.nix` and finally `buildenv/default.nix` shows that this is what happens. 

The documentation for `environment.enableDebugInfo` is not explicit if this is the intended behavior, but it sure came as a surprise for me just like @vandenoever .
