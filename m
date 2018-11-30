From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `nix copy x` works, `nix copy x --no-recursive` does not
Date: Fri, 30 Nov 2018 09:06:24 +0000
Message-ID: <51271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51271
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Same command doesn't work with `--no-recursive` is specified with a remote nix store path

### Steps to reproduce

```
$ nix copy --from 'ssh-ng://root@kix.cluster.lol' /nix/store/83rgshrij2bbycksj8w2m05vj2dixplr-chromium-dev-72.0.3608.4  --no-check-sigs

[starts copying]

$ nix copy --from 'ssh-ng://root@kix.cluster.lol' /nix/store/83rgshrij2bbycksj8w2m05vj2dixplr-chromium-dev-72.0.3608.4  --no-recursive --no-check-sigs

error: path '/nix/store/js4x05nsfhb0q4lyapsgbc6ah13126i3-chromium-72.0.3608.4' is not valid

```

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/51271
