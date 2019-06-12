From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] google-cloud-sdk: kubeconfig: don't store absolute path to gcloud binary
Date: Wed, 12 Jun 2019 15:53:04 +0000
Message-ID: <63037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63037
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
I got bitten too often by a hardcoded and disappearing path to `gcloud` in the kubectl config.

This PR fixes the google-cloud-sdk derivation to allow to apply patches on top of it, then patches google-cloud-sdk to not store absolute paths in configuration files.

Description from that patch:

> The `gcloud beta container clusters get-credentials $cluster \
> --region $region --project $project`
> command can be used to write kubectl config files.
>
> In that file, normally the absolute path to the `gcloud` binary is
> stored.
>
> This is a bad idea in NixOS. We might eventually garbage-collect that
> specific gcloud binary - and in general, would expect a nix-shell
> provided gcloud to be used.
>
> In its current state, token renewal would just start to break with the
> following error message:
>
> Unable to connect to the server: error executing access token command "/nix/store/…/gcloud config config-helper --format=json": err=fork/exec /nix/store/…/gcloud: no such file or directory output= stderr=
>
> Avoid this by storing just `gcloud` inside `cmd-path`, which causes
> kubectl to lookup the gcloud command from $PATH, which is more likely to
> keep working.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- x ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

cc @arianvp

---
GitHub: https://github.com/NixOS/nixpkgs/pull/63037
base-commit: e0818a15305561ea1ebe36203d914465fd71453d
