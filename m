From: "nagisa" <nagisa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: shellAliases are not properly escaped (also escapeShellArg does not handle newlines)
Date: Sun, 23 Apr 2017 08:57:10 +0000
Message-ID: <25143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25143
X-GitHub-Login: nagisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Strings for shell aliases are not properly escaped

### Steps to reproduce
```
environment.shellAliases.time = "/usr/bin/time -f'%P (%e real, %S kernel, %U user); %Mk resident\n%F major/%R minor pfaults; %W swaps; %c invol/%w vol contexts\n%I inputs/%O outputs; %s sck sent/%r sck recv; %k signals recv';
```
produces
```
alias time='/usr/bin/time -f'%P (%e real, %S kernel, %U user); %Mk resident
%F major/%R minor pfaults; %W swaps; %c invol/%w vol contexts
%I inputs/%O outputs; %s sck sent/%r sck recv; %k signals recv''
```
in bashrc (also invalid for other shells such as fish) rather than something resembling
```
alias time='/usr/bin/time -f'"'"'%P (%e real, %S kernel, %U user); %Mk resident\n%F major/%R minor pfaults; %W swaps; %c invol/%w vol contexts\n%I inputs/%O outputs; %s sck sent/%r sck recv; %k signals recv'"'"
```
## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
* Nix version: (run `nix-env --version`)
* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25143
