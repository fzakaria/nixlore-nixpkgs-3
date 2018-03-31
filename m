From: "gleiryag" <gleiryag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unable to query emacs packages on either melpaPackages and melpaStablePackages
Date: Sat, 31 Mar 2018 02:44:48 +0000
Message-ID: <38162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38162
X-GitHub-Login: gleiryag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Unable to query emacs packages on either melpaPackages and melpaStablePackages.  The following error shows:

error: attribute ‘ess-R-object-popup’ missing, at /nix/var/nix/profiles/per-user/root/channels/nixos/pkgs/applications/editors/emacs-modes/melpa-packages.nix:76:28

### Steps to reproduce

Run :

nix-env -f "\<nixpkgs\>" -qaP -A emacsPackagesNg.melpaPackages

or

nix-env -f "\<nixpkgs\>" -qaP -A emacsPackagesNg.melpaStablePackages

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

these paths will be fetched (0.51 MiB download, 2.47 MiB unpacked):
  /nix/store/3jnya8j7fyj9czhmq775wjr1f4ik671h-bash-4.4-p12-man
  /nix/store/dhj1dw1m3mw53qwqwydvijxqn59p0gg8-bash-4.4-p12-dev
  /nix/store/jbqdy5fzpqgdbfldjwbj36l07ikdmgyf-bash-4.4-p12-doc
  /nix/store/y433dhc69ffiyql8vh8cfa9s4jw8a0n3-bash-4.4-p12-info
fetching path ‘/nix/store/jbqdy5fzpqgdbfldjwbj36l07ikdmgyf-bash-4.4-p12-doc’...
fetching path ‘/nix/store/y433dhc69ffiyql8vh8cfa9s4jw8a0n3-bash-4.4-p12-info’...
fetching path ‘/nix/store/3jnya8j7fyj9czhmq775wjr1f4ik671h-bash-4.4-p12-man’...
fetching path ‘/nix/store/dhj1dw1m3mw53qwqwydvijxqn59p0gg8-bash-4.4-p12-dev’...

*** Downloading ‘https://cache.nixos.org/nar/1gwdas29vhj3ny2sd8ggnqvgw574gsc143n56pjy6ckzcprhqn59.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/dhj1dw1m3mw53qwqwydvijxqn59p0gg8-bash-4.4-p12-dev’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
*** Downloading ‘https://cache.nixos.org/nar/08di0250slfpvsfhm47fy4k6c5a745l0i4ywwjxkikbbq6j8yv9z.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/3jnya8j7fyj9czhmq775wjr1f4ik671h-bash-4.4-p12-man’...

*** Downloading ‘https://cache.nixos.org/nar/04dzl4jlhxhisiby9lyw2k6q2w5ns3xy1h6gfdc14qn649lshy2f.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/y433dhc69ffiyql8vh8cfa9s4jw8a0n3-bash-4.4-p12-info’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
*** Downloading ‘https://cache.nixos.org/nar/07n6wnnsa7c2vv42qbvgjc7brnwnsypgyc9lssvzl714cwn6nr1w.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/jbqdy5fzpqgdbfldjwbj36l07ikdmgyf-bash-4.4-p12-doc’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 54316  100 54316    0     0   238k      0 --:--:-- --:--:-- --:--:--  238k

100 88800  100 88800    0     0   387k      0 --:--:-- --:--:-- --:--:--  387k

100  107k  100  107k    0     0   350k      0 --:--:-- --:--:-- --:--:--  349k

100  271k  100  271k    0     0   777k      0 --:--:-- --:--:-- --:--:--  775k

 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.85, NixOS, 17.09.3129.1dcd022f01b (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.16`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/38162
