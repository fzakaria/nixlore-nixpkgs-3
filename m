From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Derivations using maven are not deterministic
Date: Mon, 11 Nov 2024 07:44:31 +0000
Message-ID: <25686.c2467444576@nixpkgs.nixlore.dev>
In-Reply-To: <25686@nixpkgs.nixlore.dev>
References: <25686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25686#issuecomment-2467444576
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding this to the `postPatch` of `buildMavenPackage` works:
```sh
  xmlstarlet ed --inplace -N "ns=http://maven.apache.org/POM/4.0.0" \
    -s "/ns:project/ns:properties" -t elem -n "project.build.outputTimestamp" -v "1980-01-01T00:01:00Z" \
    pom.xml
```
I tested this with `gol` and it is reproducible now.

PR incoming.
