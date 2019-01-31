From: "smaximov" <smaximov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gem-config: add ruby-vips
Date: Thu, 31 Jan 2019 12:37:05 +0000
Message-ID: <54979.c459328869@nixpkgs.nixlore.dev>
In-Reply-To: <54979@nixpkgs.nixlore.dev>
References: <54979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54979#issuecomment-459328869
X-GitHub-Login: smaximov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alyssais can you explain why you think `hostPlatform` should be replaced with `targetPlatform`? I've read [the manual](https://nixos.org/nixpkgs/manual/#sec-cross-platform-parameters) on platform parameters, and it suggests that `targetPlatform` should only be used for a limited class of packages. The rest of overrides in `defaultGemConfig` uses `hostPlatform`, too.

As for the `"${glib.out}"`&nbsp;&rarr;&nbsp;`"${glib}"` change, it won't work because [`glib`](https://github.com/NixOS/nixpkgs/blob/1056100039733ed9496a9d779207c1c8cb371e1a/pkgs/development/libraries/glib/default.nix#L77) is a [multiple-output package](https://nixos.org/nixpkgs/manual/#chap-multiple-output). `"${glib}"` produces a store path which differs from the store path produced by `"${glib.out}"` and contains GLib binaries only, so using it will break `ruby-vips` (it actually makes my app's test suite fail with `LoadError`).

Since `vips` is a single-output package, `"${vips.out}"` and `"${vips}"` produce the same store path. I've seen both conventions used in the gem config, can I assume that the latter is preferred?
