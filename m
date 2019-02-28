From: "emptyflask" <emptyflask@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: elasticsearch-6.5.1 fails to build on darwin
Date: Thu, 28 Feb 2019 17:43:52 +0000
Message-ID: <56536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56536
X-GitHub-Login: emptyflask
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Cannot install elasticsearch on darwin.


### Steps to reproduce
`darwin-rebuild switch` after adding pkgs.elasticsearch


## Technical details
```
building the system configuration...
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
these derivations will be built:
  /nix/store/3jmy0q5far0bmr9yashmkr149d5cn01i-elasticsearch-6.5.1.drv
  /nix/store/41fzg5kaxra4qvg480pl7893prlshxm2-system-path.drv
  /nix/store/xrkm6xyj8lq8qxqb984k1d4wp1wzdbva-system-applications.drv
  /nix/store/dgr2xaiwrm7nc5z93paqqmi22d6zqkaq-darwin-system-19.09pre170739.1a95a36dbf1.drv
building '/nix/store/3jmy0q5far0bmr9yashmkr149d5cn01i-elasticsearch-6.5.1.drv'...
unpacking sources
unpacking source archive /nix/store/dq35lj7x4dfwzj4d79rzv04npmp87pqn-elasticsearch-6.5.1.tar.gz
source root is elasticsearch-6.5.1
setting SOURCE_DATE_EPOCH to timestamp 1542335189 of file elasticsearch-6.5.1/lib/tools/security-cli/elasticsearch-security-cli-6.5.1.jar
patching sources
applying patch /nix/store/cy6jji68q4cisfp3jdlgxymwxg5fivrj-es-home-6.x.patch
patching file bin/elasticsearch-env
substituteStream(): WARNING: pattern 'ES_CLASSPATH="$ES_HOME/lib/\*"' doesn't match anything in file 'bin/elasticsearch-env'
substituteStream(): WARNING: pattern 'ES_CLASSPATH="$ES_CLASSPATH:$ES_HOME/$additional_classpath_directory/\*"' doesn't match anything in file 'bin/elasticsearch-cli'
configuring
no configure script, doing nothing
building
no Makefile, doing nothing
installing
post-installation fixup
strip is /nix/store/s33984hx2gwcg2d4dgpcm4342md19qvh-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/qhh6kzlpkrkdnnnzp1p9ndssvpdgr6xb-elasticsearch-6.5.1/lib  /nix/store/qhh6kzlpkrkdnnnzp1p9ndssvpdgr6xb-elasticsearch-6.5.1/bin
patching script interpreter paths in /nix/store/qhh6kzlpkrkdnnnzp1p9ndssvpdgr6xb-elasticsearch-6.5.1
/nix/store/qhh6kzlpkrkdnnnzp1p9ndssvpdgr6xb-elasticsearch-6.5.1/bin/elasticsearch-syskeygen: interpreter directive changed from "/bin/bash" to "/nix/store/yy537kls2vdkf1c7x2m06v4dckwyh0gs-bash-4.4-p23/bin/bash"
/nix/store/qhh6kzlpkrkdnnnzp1p9ndssvpdgr6xb-elasticsearch-6.5.1/bin/elasticsearch-env: interpreter directive changed from "/bin/bash" to "/nix/store/yy537kls2vdkf1c7x2m06v4dckwyh0gs-bash-4.4-p23/bin/bash"
/nix/store/qhh6kzlpkrkdnnnzp1p9ndssvpdgr6xb-elasticsearch-6.5.1/bin/elasticsearch-saml-metadata: interpreter directive changed from "/bin/bash" to "/nix/store/yy537kls2vdkf1c7x2m06v4dckwyh0gs-bash-4.4-p23/bin/bash"
/nix/store/qhh6kzlpkrkdnnnzp1p9ndssvpdgr6xb-elasticsearch-6.5.1/bin/elasticsearch-keystore: interpreter directive changed from "/bin/bash" to "/nix/store/yy537kls2vdkf1c7x2m06v4dckwyh0gs-bash-4.4-p23/bin/bash"
/nix/store/qhh6kzlpkrkdnnnzp1p9ndssvpdgr6xb-elasticsearch-6.5.1/bin/x-pack-env: interpreter directive changed from "/bin/bash" to "/nix/store/yy537kls2vdkf1c7x2m06v4dckwyh0gs-bash-4.4-p23/bin/bash"
/nix/store/qhh6kzlpkrkdnnnzp1p9ndssvpdgr6xb-elasticsearch-6.5.1/bin/elasticsearch-sql-cli: interpreter directive changed from "/bin/bash" to "/nix/store/yy537kls2vdkf1c7x2m06v4dckwyh0gs-bash-4.4-p23/bin/bash"
/nix/store/qhh6kzlpkrkdnnnzp1p9ndssvpdgr6xb-elasticsearch-6.5.1/bin/elasticsearch-shard: interpreter directive changed from "/bin/bash" to "/nix/store/yy537kls2vdkf1c7x2m06v4dckwyh0gs-bash-4.4-p23/bin/bash"
/nix/store/qhh6kzlpkrkdnnnzp1p9ndssvpdgr6xb-elasticsearch-6.5.1/bin/elasticsearch-setup-passwords: interpreter directive changed from "/bin/bash" to "/nix/store/yy537kls2vdkf1c7x2m06v4dckwyh0gs-bash-4.4-p23/bin/bash"
/nix/store/qhh6kzlpkrkdnnnzp1p9ndssvpdgr6xb-elasticsearch-6.5.1/bin/elasticsearch-migrate: interpreter directive changed from "/bin/bash" to "/nix/store/yy537kls2vdkf1c7x2m06v4dckwyh0gs-bash-4.4-p23/bin/bash"
/nix/store/qhh6kzlpkrkdnnnzp1p9ndssvpdgr6xb-elasticsearch-6.5.1/bin/elasticsearch-croneval: interpreter directive changed from "/bin/bash" to "/nix/store/yy537kls2vdkf1c7x2m06v4dckwyh0gs-bash-4.4-p23/bin/bash"
/nix/store/qhh6kzlpkrkdnnnzp1p9ndssvpdgr6xb-elasticsearch-6.5.1/bin/elasticsearch-certgen: interpreter directive changed from "/bin/bash" to "/nix/store/yy537kls2vdkf1c7x2m06v4dckwyh0gs-bash-4.4-p23/bin/bash"
/nix/store/qhh6kzlpkrkdnnnzp1p9ndssvpdgr6xb-elasticsearch-6.5.1/bin/elasticsearch-certutil: interpreter directive changed from "/bin/bash" to "/nix/store/yy537kls2vdkf1c7x2m06v4dckwyh0gs-bash-4.4-p23/bin/bash"
/nix/store/qhh6kzlpkrkdnnnzp1p9ndssvpdgr6xb-elasticsearch-6.5.1/bin/.elasticsearch-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/yy537kls2vdkf1c7x2m06v4dckwyh0gs-bash-4.4-p23/bin/bash"
/nix/store/qhh6kzlpkrkdnnnzp1p9ndssvpdgr6xb-elasticsearch-6.5.1/bin/elasticsearch-translog: interpreter directive changed from "/bin/bash" to "/nix/store/yy537kls2vdkf1c7x2m06v4dckwyh0gs-bash-4.4-p23/bin/bash"
/nix/store/qhh6kzlpkrkdnnnzp1p9ndssvpdgr6xb-elasticsearch-6.5.1/bin/elasticsearch-users: interpreter directive changed from "/bin/bash" to "/nix/store/yy537kls2vdkf1c7x2m06v4dckwyh0gs-bash-4.4-p23/bin/bash"
/nix/store/qhh6kzlpkrkdnnnzp1p9ndssvpdgr6xb-elasticsearch-6.5.1/bin/elasticsearch-cli: interpreter directive changed from "/bin/bash" to "/nix/store/yy537kls2vdkf1c7x2m06v4dckwyh0gs-bash-4.4-p23/bin/bash"
/nix/store/qhh6kzlpkrkdnnnzp1p9ndssvpdgr6xb-elasticsearch-6.5.1/bin/x-pack-security-env: interpreter directive changed from "/bin/bash" to "/nix/store/yy537kls2vdkf1c7x2m06v4dckwyh0gs-bash-4.4-p23/bin/bash"
/nix/store/qhh6kzlpkrkdnnnzp1p9ndssvpdgr6xb-elasticsearch-6.5.1/bin/x-pack-watcher-env: interpreter directive changed from "/bin/bash" to "/nix/store/yy537kls2vdkf1c7x2m06v4dckwyh0gs-bash-4.4-p23/bin/bash"
/nix/store/qhh6kzlpkrkdnnnzp1p9ndssvpdgr6xb-elasticsearch-6.5.1/bin/x-pack/croneval: interpreter directive changed from "/bin/bash" to "/nix/store/yy537kls2vdkf1c7x2m06v4dckwyh0gs-bash-4.4-p23/bin/bash"
/nix/store/qhh6kzlpkrkdnnnzp1p9ndssvpdgr6xb-elasticsearch-6.5.1/bin/x-pack/certutil: interpreter directive changed from "/bin/bash" to "/nix/store/yy537kls2vdkf1c7x2m06v4dckwyh0gs-bash-4.4-p23/bin/bash"
/nix/store/qhh6kzlpkrkdnnnzp1p9ndssvpdgr6xb-elasticsearch-6.5.1/bin/x-pack/setup-passwords: interpreter directive changed from "/bin/bash" to "/nix/store/yy537kls2vdkf1c7x2m06v4dckwyh0gs-bash-4.4-p23/bin/bash"
/nix/store/qhh6kzlpkrkdnnnzp1p9ndssvpdgr6xb-elasticsearch-6.5.1/bin/x-pack/migrate: interpreter directive changed from "/bin/bash" to "/nix/store/yy537kls2vdkf1c7x2m06v4dckwyh0gs-bash-4.4-p23/bin/bash"
/nix/store/qhh6kzlpkrkdnnnzp1p9ndssvpdgr6xb-elasticsearch-6.5.1/bin/x-pack/certgen: interpreter directive changed from "/bin/bash" to "/nix/store/yy537kls2vdkf1c7x2m06v4dckwyh0gs-bash-4.4-p23/bin/bash"
/nix/store/qhh6kzlpkrkdnnnzp1p9ndssvpdgr6xb-elasticsearch-6.5.1/bin/x-pack/users: interpreter directive changed from "/bin/bash" to "/nix/store/yy537kls2vdkf1c7x2m06v4dckwyh0gs-bash-4.4-p23/bin/bash"
/nix/store/qhh6kzlpkrkdnnnzp1p9ndssvpdgr6xb-elasticsearch-6.5.1/bin/x-pack/sql-cli: interpreter directive changed from "/bin/bash" to "/nix/store/yy537kls2vdkf1c7x2m06v4dckwyh0gs-bash-4.4-p23/bin/bash"
/nix/store/qhh6kzlpkrkdnnnzp1p9ndssvpdgr6xb-elasticsearch-6.5.1/bin/x-pack/syskeygen: interpreter directive changed from "/bin/bash" to "/nix/store/yy537kls2vdkf1c7x2m06v4dckwyh0gs-bash-4.4-p23/bin/bash"
/nix/store/qhh6kzlpkrkdnnnzp1p9ndssvpdgr6xb-elasticsearch-6.5.1/bin/x-pack/saml-metadata: interpreter directive changed from "/bin/bash" to "/nix/store/yy537kls2vdkf1c7x2m06v4dckwyh0gs-bash-4.4-p23/bin/bash"
/nix/store/qhh6kzlpkrkdnnnzp1p9ndssvpdgr6xb-elasticsearch-6.5.1/bin/.elasticsearch-plugin-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/yy537kls2vdkf1c7x2m06v4dckwyh0gs-bash-4.4-p23/bin/bash"
patching /nix/store/qhh6kzlpkrkdnnnzp1p9ndssvpdgr6xb-elasticsearch-6.5.1/modules/x-pack-ml/platform/linux-x86_64/bin/categorize...
/nix/store/zchs18skjv75qg2iy0srwz1dvrrmfkv7-stdenv-darwin/setup: line 107: patchelf: command not found
builder for '/nix/store/3jmy0q5far0bmr9yashmkr149d5cn01i-elasticsearch-6.5.1.drv' failed with exit code 127
cannot build derivation '/nix/store/xrkm6xyj8lq8qxqb984k1d4wp1wzdbva-system-applications.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/41fzg5kaxra4qvg480pl7893prlshxm2-system-path.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/dgr2xaiwrm7nc5z93paqqmi22d6zqkaq-darwin-system-19.09pre170739.1a95a36dbf1.drv': 1 dependencies couldn't be built
error: build of '/nix/store/dgr2xaiwrm7nc5z93paqqmi22d6zqkaq-darwin-system-19.09pre170739.1a95a36dbf1.drv' failed
```

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.
```
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
these paths will be fetched (0.32 MiB download, 1.90 MiB unpacked):
  /nix/store/7z83i4jdl1fr3a2k19k961a2rhhfyl8r-bash-interactive-4.4-p23-doc
  /nix/store/a3d3z2078x5ya7b7gnq0kj7bib2smhmj-bash-interactive-4.4-p23-dev
copying path '/nix/store/7z83i4jdl1fr3a2k19k961a2rhhfyl8r-bash-interactive-4.4-p23-doc' from 'https://cache.nixos.org'...
copying path '/nix/store/a3d3z2078x5ya7b7gnq0kj7bib2smhmj-bash-interactive-4.4-p23-dev' from 'https://cache.nixos.org'...
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
 - system: `"x86_64-darwin"`
 - host os: `Darwin 18.2.0, macOS 10.14.2`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.2`
 - channels(jon): `"darwin, home-manager, nixpkgs-19.09pre170739.1a95a36dbf1"`
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
 - nixpkgs: `/Users/jon/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/56536
