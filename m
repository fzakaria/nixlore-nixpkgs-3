From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bazel fails to execute in a project containing a .bazelversion file
Date: Wed, 29 Nov 2023 16:31:44 +0000
Message-ID: <80950.c1832281780@nixpkgs.nixlore.dev>
In-Reply-To: <80950@nixpkgs.nixlore.dev>
References: <80950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80950#issuecomment-1832281780
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I appreciate your point that if we're using Nix already, we could use it to choose the Bazel version directly. However, I don't know how to do that. I see that there are both "bazel_5" and "bazel_6" packages, per your earlier example (though _search.nixos.org_ doesn't find them).

If you search for "bazel" you find `bazel_4`, `bazel_5` and `bazel` (`bazel_6` probably not being shown because bazel is a shorter name for the same thing), see https://search.nixos.org/packages?channel=23.05&from=0&size=50&sort=relevance&type=packages&query=bazel

> Is there a technique to specify the exact version down to the patch release number?

Not directly. There is only one package per major version. But there is another dimension to this; meaning if you use a specific nixpkgs commit (via pinning / flake lock) or channel you can choose a specific Bazel version -- as long as this version made its way into the nixpkgs collection. For example `bazel_6` is at version 6.2.0 in nixos-23.05 but at version 6.4.0 in nixos-unstable right now.
