From: "deviant" <deviant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Visual Studio Code Live Share does not function (missing libstdc++)
Date: Mon, 22 Mar 2021 11:45:12 +0000
Message-ID: <41189.c803999947@nixpkgs.nixlore.dev>
In-Reply-To: <41189@nixpkgs.nixlore.dev>
References: <41189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41189#issuecomment-803999947
X-GitHub-Login: deviant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@winterqt hi! looks like 2 is unrelated to the extension and rather because `vscode-with-extensions` does not have a `pname`. (I'm assuming you're setting `programs.vscode.package = ...` here, please correct me if I'm wrong)

This is a *technically* a bug in home-manager but is also kind of inherent to how wrapping works— wrapper derivations often have a different name to the package they're wrapping (and wrapped packages sometimes have a `pname` of `<package>-unwrapped`, etc), so it's not really safe to rely on. It's a wild west out here!

I would propose the following fix:
1. change `vscode-with-extensions` in nixpkgs to inherit `passthru`. this will expose the `executableName` attribute used by the VSCode, VSCodium, etc packages to identify which variant they are.
2. replace `cfg.package.pname` in home-manager with `cfg.package.executableName`

---

I'm not so sure about 1, could you open a new issue for that? I'm certain that the original issue is no longer relevant (#100583 should have fixed it, and my recent changes take care of it subsequently breaking again). I've tried what @jraygauthier wrote on latest nixos-unstable (f5e8bdd07d1afaabf6b37afc5497b1e498b8046f) and it works fine for me.

I don't know enough about how home-manager's `vscode.extensions` option functions to offer further insight right now, but I'd probably recommend using that over `vscode-with-extensions` if we can get it to work.

---

@aanderse mind closing this again? `vsls-agent` is [wrapped](https://github.com/NixOS/nixpkgs/blob/64ed9a9a999bf1f8d44f8fb8dd2ee307de1aa3de/pkgs/misc/vscode-extensions/ms-vsliveshare-vsliveshare/default.nix#L121-L124) now, which should resolve the original issue.
