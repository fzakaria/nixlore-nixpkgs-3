From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [Draft] Ruby vulnerability roundup 001
Date: Tue, 02 Apr 2019 17:13:39 +0000
Message-ID: <58823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58823
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Vulnerable packages ([more details](https://gist.githubusercontent.com/primeos/9eb81de24a1d09230566f74fd476b787/raw/bf84f134e9c1bde9e7ad6b10f01d20af9c6e5f8e/log.txt))

- [ ] mikutter
- [ ] ppl-address-book
- [ ] ledger-web
- [ ] ~~redmine~~
- [ ] ~~redmine_4~~
- [ ] ptask
- [ ] pt
- [ ] taskjuggler
- [ ] frab
- [ ] riemann-dash
- [ ] sensu
- [ ] ejson
- [ ] chefdk
- [ ] rhc
- [ ] sass
- [ ] sassc
- [ ] compass
- [ ] redis-dump
- [ ] lolcat
- [ ] mpdcron
- [ ] fpm
- [ ] bcat
- [ ] metasploit
- [ ] r10k
- [ ] applications/version-management/gitlab/rubyEnv-ee
- [ ] applications/version-management/gitlab/rubyEnv-ce
- [ ] applications/misc/taskjuggler/3.x

### Log output

https://gist.githubusercontent.com/primeos/9eb81de24a1d09230566f74fd476b787/raw/bf84f134e9c1bde9e7ad6b10f01d20af9c6e5f8e/log.txt

Can be searched by the path to the `Gemfile.lock` in `nixpkgs`, e.g.:
```
Gemfile: ./pkgs/applications/networking/instant-messengers/mikutter/Gemfile.lock
```

### TODO

This is only a draft by running something as simple as the following script inside a `nixpkgs` checkout:
```
#!/usr/bin/env nix-shell
#!nix-shell -i bash -p bundler-audit

set -o errexit
set -o nounset

bundler-audit update

GEMFILES="$(find -name Gemfile.lock)"

#rm -f /tmp/gemfile-paths.txt

for GEMFILE in $GEMFILES; do
  pushd "$(dirname $GEMFILE)" > /dev/null
  echo "Gemfile: $GEMFILE"
  bundler-audit check || echo "$PWD" >> /tmp/gemfile-paths.txt
  popd > /dev/null
done
```

It might be a good idea to automate this and cc the maintainers (after some testing and maybe with a better output) but I do not have much time for this at the moment. Maybe someone else is interested and has time?

Feedback is welcome.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/58823
