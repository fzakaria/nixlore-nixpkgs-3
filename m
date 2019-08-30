From: "schonfinkel" <schonfinkel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: pip 19.1.1 -> 19.2.3
Date: Fri, 30 Aug 2019 13:53:55 +0000
Message-ID: <67734.c526610332@nixpkgs.nixlore.dev>
In-Reply-To: <67734@nixpkgs.nixlore.dev>
References: <67734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67734#issuecomment-526610332
X-GitHub-Login: schonfinkel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> might be best to base the branch upon staging (if only to check that @FRidh hasn't done the work already xD)

Thanks for the reply, this seems to rebuild quite a lot of packages and if there are already updates by the maintainer I'm closing this.

A quick look at the `upstream/staging` branch:
```
$ git log --oneline --grep="pip" --since=2.month
8867b242b6b Merge pull request #67567 from mmahut/gitlab-ci-pipelines-exporter
eee23c116f1 prometheus-gitlab-ci-pipelines-exporter: init at 0.2.5
bd1fc9f9bed postgresqlPackages: mark pg_auto_failover and pipelinedb broken for PG < 11
62d242d1cdc roon-server: Add actual user piping
769de8c4755 Merge pull request #65965 from r-ryantm/auto-update/lesspipe
0a02aed96c0 lesspipe: 1.83 -> 1.84
bff639207ff Merge pull request #65905 from r-ryantm/auto-update/epiphany
c5ec1b12af2 epiphany: 3.32.3 -> 3.32.4
14be42251cf squashfuse - fix sha for 0.1.103
d5dadfa0595 pythonPackages.azure-storage-blob: refactor
b0403da8596 pythonPackages.azure-mgmt-common: refactor
dbb5c800e2e lesspipe: 1.82 -> 1.83
f15625a6c03 knot-resolver: 4.0.0 -> 4.1.0 (security)
9efdd2e4347 knot-resolver: 3.2.1 -> 4.0.0
c793a1d4223 gnupg: 2.2.16 -> 2.2.17
983e56b74c0 vapoursynth: wrap vspipe
52d5b7a1447 pythonPackage.pip-tools: 3.3.2 -> 3.8.0 (#63632)
```
