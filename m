From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/34] PHP: Make the default package more sane [v3]
Date: Tue, 31 Mar 2020 20:31:44 +0000
Message-ID: <83896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83896
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Our old PHP derivation was crazy big with a crazy amount of enabled extensions that also had a crazy amount of defaults that we pulled in, yet excluded some extensions that would have been nice to have by default.

This is a follow up on: #82348 to utilize #79377 more. And also a follow-up on all of the work done by me and @talyz in #82794 and #83514

But this grew a bit more, and was more complex than I imagined when I started this. But it became a collaboration project with @talyz to finish everything up.

We have also written the initial documentation for PHP in NixOS.

#### The current PHP
The current closure size is:
```
/nix/store/4ga497cqvz04vcyw9lf7s74ymrc6r28g-php-7.4.3	234.3M
````

And this contains things (among others) like:
```
/nix/store/y5166rf2lkxkf3991qm390vn92czgfgh-openldap-2.4.49          	 53.6M
/nix/store/2zsgfrkp0hn878rnrp0azpmy76ljm2b0-linux-pam-1.3.1          	 53.6M
```
#### The new smaller PHP
Here we have a smaller closure size:
```
/nix/store/10867i6grp8w8p6p6k1w8rxiwza5nyyy-php-with-extensions-7.4.3	189.4M
```
And we have a smaller base package:
```
/nix/store/v5v6wn207ibpp6n90z05f11k7svq94wd-php-7.4.3	 85.5M
```
###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [X] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [X] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [X] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/83896
base-commit: f74f2f354866c828248a419ef9a2cbddc793b7f9
