From: "bgamari" <bgamari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gitlab-rake is broken as non-root
Date: Wed, 23 Jan 2019 02:10:58 +0000
Message-ID: <54490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54490
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`gitlab-rake` of both the `gitlab` and `gitlab-ee` packages fails to run.

### Steps to reproduce

On a NixOS machine enable `services.gitlab.enabled` and run `gitlab-rake`. Unless run as `root` it will fail with:
```
$ gitlab-rake
rake aborted!
LoadError: cannot load such file -- /nix/store/bmhifbjns6r12mjiwdyxfmkdjbjcvsmg-gitlab-ee-11.6.3/share/gitlab/config/application
/nix/store/bmhifbjns6r12mjiwdyxfmkdjbjcvsmg-gitlab-ee-11.6.3/share/gitlab/Rakefile:5:in `require'
/nix/store/bmhifbjns6r12mjiwdyxfmkdjbjcvsmg-gitlab-ee-11.6.3/share/gitlab/Rakefile:5:in `<top (required)>'
/nix/store/lz337gani72ccbhrv6l2wxvbm6s2jp1s-gitlab-env-11.6.3/lib/ruby/gems/2.5.0/gems/rake-12.3.1/exe/rake:27:in `<top (required)>'
(See full trace by running task with --trace)
```
## Technical details
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.48, NixOS, 19.03pre162671.44b02b52ea6 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-19.03pre162671.44b02b52ea6"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/54490
