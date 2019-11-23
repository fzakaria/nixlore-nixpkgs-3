From: "aristaeus" <aristaeus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/awstats: refactor module
Date: Sat, 23 Nov 2019 10:57:25 +0000
Message-ID: <73959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73959
X-GitHub-Login: aristaeus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
After some discussion in https://github.com/NixOS/nixpkgs/pull/72961, I took over as the maintainer for awstats with a mandate to refactor it. The new module is much more flexible, and should cover most use cases.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Examples
```
service.awstats = {
  enable = true;
  configs = {
    "basic.com" = {
      logFile = "/path/to/log/file";
      # in this case you can access the stats at basic.com/awstats
    };
    "advancedconfig" = {
      logFile = "/path/to/log/file";
      domain = "foo.com";
      hostAliases = "www.foo.com";
      extraConfig = {
        "ValidHTTPCodes" = "404";
      };
      webService = {
        hostname = "awstats.foo.com";
	urlPrefix = "";
      };
    };
    "mail.com" = {
      type = "mail";
      logFile = "journalctl $OLD_CURSOR -u postfix.service | ${pkgs.perl}/bin/perl ${package.out}/share/awstats/tools/maillogconvert.pl standard |";
      logFormat = "%time2 %email %email_r %host %host_r %method %url %code %bytesd";
    };
  };
  updateAt = "hourly";
};
```
@griff I haven't tested the mail config but it should mostly work - let me know how you go.

If anyone else can test this too that would be good. @aanderse

---
GitHub: https://github.com/NixOS/nixpkgs/pull/73959
base-commit: 826d61e5d9602969092fb129c7e0944a2a91249a
