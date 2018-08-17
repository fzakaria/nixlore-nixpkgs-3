From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] New lib.makeFullPerlPath function
Date: Fri, 17 Aug 2018 13:32:01 +0000
Message-ID: <45260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45260
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added a helper function to make a PERL5LIB environment variable for a list of perlPackages and all associated runtime dependencies. This function is a more full featured version of stdenv.lib.makePerlPath.

NOTE: I'm not a functional programmer and this is my first nix function written from scratch, so I would greatly appreciate constructive criticism on how to better write this function. I'm also not sure where the best spot for this function is, so if it should be somewhere else please advise.

###### Motivation for this change
Currently lib.makePerlPath doesn't factor in dependencies. If you need to generate a PERL5LIB environment variable you're out of luck, so this function adds this missing functionality.

Use case for a sysadmin who has developers who don't want to deal with Nix and just want their legacy apps to work:
`services.httpd = {
enable = true;
extraConfig = ''
ScriptAlias "/cgibin" "/var/www/cgi"
SetEnv PERL5LIB ${with pkgs.perlPackages; [ CGI URI DBI MIMELite ImageSize ]}
'';`

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/45260
base-commit: 38396acd3be4f5d3e71be10be5d0431d6a16f271
