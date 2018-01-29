From: "katyo" <katyo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Fix package colm meta (platforms = unix)
Date: Mon, 29 Jan 2018 09:10:34 +0000
Message-ID: <34375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34375
X-GitHub-Login: katyo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Currently the `meta.platforms` attribute of colm is an x86_64 machines only:

https://github.com/NixOS/nixpkgs/blob/c2b668ee7264000b10d554754150ea9305b6ef3d/pkgs/development/compilers/colm/default.nix#L25

But actually colm is a cross-platform unix application, so platforms must be `unix`.

### Steps to reproduce

Install `colm` package on machines besides `x86_64-linux` and `x86_64-darwin`.

## Technical details

```
these paths will be fetched (0.51 MiB download, 2.47 MiB unpacked):
  /nix/store/4rplwj4x74vqsl9mi8zv5f2rhpmzqakq-bash-4.4-p12-man
  /nix/store/fpyrklm5l8iqpm7y0kin4n73mgybpaj0-bash-4.4-p12-doc
  /nix/store/jv8pki49dyp6myjvvnannvvm74p9qkx9-bash-4.4-p12-info
  /nix/store/m1sjp85kczjihc4kvr0xvqmwf38njwz0-bash-4.4-p12-dev
fetching path ‘/nix/store/fpyrklm5l8iqpm7y0kin4n73mgybpaj0-bash-4.4-p12-doc’...
fetching path ‘/nix/store/jv8pki49dyp6myjvvnannvvm74p9qkx9-bash-4.4-p12-info’...
*** Downloading ‘https://cache.nixos.org/nar/07n6wnnsa7c2vv42qbvgjc7brnwnsypgyc9lssvzl714cwn6nr1w.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/fpyrklm5l8iqpm7y0kin4n73mgybpaj0-bash-4.4-p12-doc’...
*** Downloading ‘https://cache.nixos.org/nar/04dzl4jlhxhisiby9lyw2k6q2w5ns3xy1h6gfdc14qn649lshy2f.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/jv8pki49dyp6myjvvnannvvm74p9qkx9-bash-4.4-p12-info’...
   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
     %  Tot al      %  Re cei ve d %  Xf erd    Ave ra g e  Spe ed     Ti m e     T im e       Tim e   C urrDenlt
 o   a  d          U  p   l  o   a  d         Dl oaTd  oUptloaad  l T ot al    SSpepnt e  nt  Le ft   Sp eedL
ef  0t       0  S  p0  e  e 0d   
     0        00        0  -- :-- :--0 - -:- -:- - - -:0-- :--        0 0    0  100  271k  100  271k    0     0   271k      0  0:00:01 --:--:--  0:00:01 1435k
100  107k  100  107k    0     0   107k      0  0:00:01 --:--:--  0:00:01  499k


fetching path ‘/nix/store/m1sjp85kczjihc4kvr0xvqmwf38njwz0-bash-4.4-p12-dev’...
fetching path ‘/nix/store/4rplwj4x74vqsl9mi8zv5f2rhpmzqakq-bash-4.4-p12-man’...

*** Downloading ‘https://cache.nixos.org/nar/13hhbbd3marwdq4vrm377pc1ppb6xayqq71b19lrjyzgfjmhpnrb.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/m1sjp85kczjihc4kvr0xvqmwf38njwz0-bash-4.4-p12-dev’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
*** Downloading ‘https://cache.nixos.org/nar/08di0250slfpvsfhm47fy4k6c5a745l0i4ywwjxkikbbq6j8yv9z.nar.xz’ (signed by ‘cache.nixos.org-1’) to ‘/nix/store/4rplwj4x74vqsl9mi8zv5f2rhpmzqakq-bash-4.4-p12-man’...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100 88800  100 88800    0     0  88800      0  0:00:01 --:--:--  0:00:01 1970k

100 54316  100 54316    0     0  54316      0  0:00:01 --:--:--  0:00:01  120k

 - system: `"i686-linux"`
 - host os: `Linux 4.9.78, NixOS, 17.09.2873.4c3c0e824aa (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.16`
 - channels(kayo): `""`
 - channels(root): `"nixos-17.09.2873.4c3c0e824aa"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/34375
