From: "MMesch" <MMesch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: elasticsearch ES_HOME variable missing and runtime /nix/store access
Date: Thu, 25 Oct 2018 13:56:20 +0000
Message-ID: <49102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49102
X-GitHub-Login: MMesch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

It seems that `elasticsearch` is not setting `ES_HOME` that it needs to run. If `ES_HOME` is set manually, `elasticsearch` tries to write into `/nix/store` on runtime. This might be something that should be fixed in the package.

### Steps to reproduce

```
$ nix-shell -p elasticsearch
$ elasticsearch
You must set the ES_HOME var
$ which elasticsearch
/nix/store/jljbj4s3bpkhnfwdy3345sj32gmd1rys-elasticsearch-6.3.2/bin/elasticsearch
$ export ES_HOME=/nix/store/jljbj4s3bpkhnfwdy3345sj32gmd1rys-elasticsearch-6.3.2
$ elasticsearch
Exception in thread "main" org.elasticsearch.bootstrap.BootstrapException: org.elasticsearch.cli.UserException: unable to create temporary keystore at [/nix/store/jljbj4s3bpkhnfwdy3345sj32gmd1rys-elasticsearch-6.3.2/config/elasticsearch.keystore.tmp]
```

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.15.0-33-generic, Ubuntu, 16.04.5 LTS (Xenial Xerus)`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.1.2`
 - channels(xxxx): `"nixpkgs-19.03pre155767.8070a6333f3"`
 - nixpkgs: `/home/xxxx/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/49102
