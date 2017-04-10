From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Accept strings with Nix paths as proper shells
Date: Mon, 10 Apr 2017 08:32:04 +0000
Message-ID: <24786.c292883807@nixpkgs.nixlore.dev>
In-Reply-To: <24786@nixpkgs.nixlore.dev>
References: <24786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24786#issuecomment-292883807
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nbp `shell = toString (writeScript "foo" "....");`. `toString` is needed because `writeScript` is not a "shell" derivation (it doesn't have `shellPath` attribute), so I need to indicate that I know what I'm doing. Without the patch even this is not possible, although type of `users.extraUsers.*.shell` (`either shellPackage path`) indicates as if it should be.

More elaborated, it doesn't work now because:

* `shellPackage.check = x: (package.check x) && (hasAttr "shellPath" x)` doesn't behave well with strings-paths from Nix store: it gets `true` from `package.check` and then throws on `hasAttr`. Instead I now only allow proper derivations as `shellPackage`s;
*  Similarly, `toShellPath` won't work because `shellPath` returns `false` but `package` returns `true` for such string so we get an exception again.
