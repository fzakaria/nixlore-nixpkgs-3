From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs.tcltls doesn't seem to work / add tcl.withPackages
Date: Sat, 31 Jul 2021 23:54:20 +0000
Message-ID: <38406.c890418035@nixpkgs.nixlore.dev>
In-Reply-To: <38406@nixpkgs.nixlore.dev>
References: <38406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38406#issuecomment-890418035
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This partially fixes it. If I include `buildInputs = [ tcl tcltls ]` then `tclsh` at build time has access to tls. **But at runtime it doesn't**. If I'm building a tcl application then I assume the standard configure/build setup will handle this, but if I'm building a separate package that merely needs to be able to invoke `tclsh` at runtime with libraries available, this doesn't help.

Experimentally, instead of using `pkgs.tcl`, I can use `buildEnv { name = tcl.name; paths = [ tcl tcltls ]; }` and `tclsh` will now pick up the packages (it seems to look at `../lib` from whatever path it was invoked from), but I only found this out by accident. It also seems to be completely undocumented (`auto_path` is not documented as containing anything related to the executable path).

I think what we're missing is a `tcl.withPackages` function. This could return a copy of `tcl` with `bin/tclsh` wrapped for `TCLLIBPATH`, or it could just use `buildEnv` and rely on that working (though this means symlinking `tclsh` to another location will break it, and it relies on undocumented behavior). Or maybe both at once (this way we aren't relying on undocumented behavior, and we also get any man pages that libraries may have).

Traditionally `withPackages` functions take a function and pass a set of packages to them. We don't have tcl libraries nested in a package set the way we do with other languages so we can't do that unless we want to curate a set of known packages, but that seems like a maintenance issue. So maybe we could call it e.g. `withTclLibs` instead. Or we could move all known tcl libraries into a `tclPackages` set.
