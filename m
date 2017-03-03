From: "mbbx6spp" <mbbx6spp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kafka: 0.10.1.1 -> 0.10.2.0
Date: Fri, 03 Mar 2017 21:48:44 +0000
Message-ID: <23439.c284079341@nixpkgs.nixlore.dev>
In-Reply-To: <23439@nixpkgs.nixlore.dev>
References: <23439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23439#issuecomment-284079341
X-GitHub-Login: mbbx6spp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wasn't able to run the `nix-shell -p nox --run "nox-review wip"` successfully because of what appears to be an unrelated problem (`llvm_40` doesn't exist but the `libclc` package lambda has the named arg as an input), but I was able to do `nix-env -f . -iA nixos.apacheKafka` without issue and I verified the SHA256 of the external source:

```bash
$ nix-prefetch-url http://ftp.wayne.edu/apache/kafka/0.10.2.0/kafka_2.12-0.10.2.0.tgz
downloading ‘http://ftp.wayne.edu/apache/kafka/0.10.2.0/kafka_2.12-0.10.2.0.tgz’... [31607/33224 KiB, 3508.3 KiB/s]
path is ‘/nix/store/ridivj2wvc5pvz3h6ilnfqgn2xc7858c-kafka_2.12-0.10.2.0.tgz’
0py43s6zv8z7wr2lk8403k07xxckl11gla3vs4gr99lixc4whis1
```
