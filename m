From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Mutated store paths
Date: Thu, 28 Jun 2018 19:30:56 +0000
Message-ID: <42739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42739
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I bumped into a weird permission problem in nix store and when digging into it, I found out that there were some paths that had been mutated:

```
$ sudo nix-store --verify --check-contents --repair
reading the Nix store...
checking path existence...
checking hashes...
path '/nix/store/s7jlb60pgwp308gp85han2p31vz0n792-python3.6-pyOpenSSL-17.5.0' was modified! expected hash 'sha256:1p77cpnsab9gpdf34gm32c194lvmb3angc5sx75lx87x9n45klxa', got 'sha256:0all05zdy2fj8blp8v78ds49gbg7bpsv9ghawlg8j0yncp3a7d24'
copying path '/nix/store/s7jlb60pgwp308gp85han2p31vz0n792-python3.6-pyOpenSSL-17.5.0' from 'https://cache.nixos.org'...
path '/nix/store/x9yd5nwcqndjmqzpysfhl426wwpzbqz9-python2.7-bootstrapped-pip-10.0.1' was modified! expected hash 'sha256:0p5y43lp2pxwwysmr1avwrxx9zcrm9pja98mrff4kncvasmzhwg2', got 'sha256:0m92a2ylzn25k0nmwdzpjqmjih7i727kadagnhcs31yq9b47i6n3'
copying path '/nix/store/x9yd5nwcqndjmqzpysfhl426wwpzbqz9-python2.7-bootstrapped-pip-10.0.1' from 'https://cache.nixos.org'...
path '/nix/store/ylw0c8y390vh8xxcyanxvaxb9s1wjwxx-python3.6-pyOpenSSL-17.5.0' was modified! expected hash 'sha256:0gfv1qkkxpwqr6mi38fibdyps71yyp5gmhxmca1l9v2in8yghpqr', got 'sha256:17vj386l2c59p5sa7np66l4wjs6bqjhv033xpq1s0zc75cr50ac3'
copying path '/nix/store/ylw0c8y390vh8xxcyanxvaxb9s1wjwxx-python3.6-pyOpenSSL-17.5.0' from 'https://cache.nixos.org'...
path '/nix/store/zda2m151qxg6wz6qirh56ij6fn4hdscz-python3.6-pyOpenSSL-17.5.0' was modified! expected hash 'sha256:1vwd7q5mf5sx7937x2i74iwwvi8m6550vq4n12cmx7f02s8pafby', got 'sha256:0a3fbbzp5w66riq850l7l21l9bh18vaxwcdmpnnwvjvkiw5qcgrh'
copying path '/nix/store/zda2m151qxg6wz6qirh56ij6fn4hdscz-python3.6-pyOpenSSL-17.5.0' from 'https://cache.nixos.org'...
```

To the best of my knowledge, I haven't done anything to mutate them. At least, not knowingly as I don't even know how to mutate them. I'm a bit worried that there is something wrong somewhere..

### Steps to reproduce

Unfortunately, I have no idea how reproduce. I'm reporting it here in case someone else has similar issues or ideas what could have caused this. Just in case there is something that can cause this kind of errors for anyone.


## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.42, NixOS, 18.09.git.5da8543 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0.2`
 - nixpkgs: `/etc/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/42739
