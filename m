From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Emacs trivialBuild does not seem to pick up dependencies
Date: Tue, 28 Jan 2020 09:44:31 +0000
Message-ID: <78680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78680
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The trivialBuild function for emacs derivations does not seem to fully pick up elisp dependencies when byte-compiling. I can verify that the load path is modified however so I am not sure what the cause is.

**To Reproduce**
1. Try to build this
```
{ trivialBuild, fetchFromGitHub, lsp-mode }:

trivialBuild rec {
  pname = "lsp-latex";
  version = "support-texlab-v1.0";

  src = fetchFromGitHub {
    owner = "ROCKTAKEY";
    repo = "lsp-latex";
    rev = version;
    sha256 = "0k4ps8jcvzp7x8v49ln76qlqrpa6p099w7mazx0hcxjvpw2qg69m";
  };

  packageRequires = [ lsp-mode ];
}
```
2. Get the error 
```
In toplevel form:
lsp-latex.el:30:1:Error: Cannot open load file: No such file or directory, lsp-mode
```
Also seem to get similar errors if I try to require different packages

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.98, NixOS, 20.03pre210639.e59dcf8ccec (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.2`
 - channels(alex): `""`
 - channels(root): `"nixos-20.03pre210639.e59dcf8ccec, home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/78680
