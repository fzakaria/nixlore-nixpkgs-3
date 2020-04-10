From: "danielfullmer" <danielfullmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/zoneminder: fix evaluation with new php refactor
Date: Fri, 10 Apr 2020 23:19:16 +0000
Message-ID: <84952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84952
X-GitHub-Login: danielfullmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Zoneminder is currently broken in master, I believe as a result of recently merging https://github.com/NixOS/nixpkgs/pull/83896. In this PR I've fixed the evaluation and also added a test to hopefully catch regressions in the future.

This PR should be ready to merge after #84993.

---
Original issue (now fixed thanks to @talyz below):

However, the phpfm service still does not yet work.

The included test fails with:
```
machine: must succeed: curl --fail http://localhost:8095/
machine # [   15.334307] nginx[778]: 2020/04/10 19:14:14 [error] 779#779: *2 FastCGI sent in stderr: "PHP message: Unable to connect to ZM DB SQLSTATE[HY000] [2002] No such file or directoryPHP message: PHP Fatal error:  Uncaught Error: Call to a member function query() on null in /nix/store/cj1xaxbwisjm3vj3nwnc408b50l7l7m8-zoneminder-1.34.3/share/zoneminder/www/includes/config.php:165
machine # [   15.336875] nginx[778]: Stack trace:
machine # [   15.337622] nginx[778]: curl: (22) The reque#0 /nix/store/cj1xaxbwisjm3vj3nwnc408b50l7l7m8-zoneminder-1.34.3/share/zoneminder/www/includes/config.php(140): loadConfig()
machine # [   15.339833] sted URL returned enginx[778]: #1 /nix/store/cj1xaxbwisjm3vj3nwnc408b50l7l7m8-zoneminder-1.34.3/share/zoneminder/www/index.php(46): require_once('/nix/store/cj1x...')
machine # [   15.342032] nginx[778]: #2 {main}
machine # [   15.342566] nginx[778]:   thrown in /nix/store/cj1xaxbwisjm3vj3nwnc408b50l7l7m8-zoneminder-1.34.3/share/zoneminder/www/includes/config.php on line 165" while reading response header from upstream, client: 127.0.0.1, server: localhost, request: "GET / HTTP/1.1", upstream: "fastcgi://unix:/run/phpfpm/zoneminder.sock:", host: "localhost:8095"rror: 500 Internal Server Error
```
It appears to fail here:
https://github.com/ZoneMinder/zoneminder/blob/689956bba738de157ebf31f2e9e22f02bc574686/web/includes/database.php#L59
However, as far as I can tell, the DB connection parameters are set correctly.

I'm not very familiar with PHP to properly debug this. I was hoping I could get some feedback from @etu or @talyz if they have any ideas if this is a result of their PR.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/84952
base-commit: 0e2a4780df77327adc2acb69d1468ba938278773
