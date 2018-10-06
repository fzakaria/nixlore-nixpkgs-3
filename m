From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Backport of #43811 jdk updates (help needed)
Date: Sat, 06 Oct 2018 07:58:52 +0000
Message-ID: <43842.c427554951@nixpkgs.nixlore.dev>
In-Reply-To: <43842@nixpkgs.nixlore.dev>
References: <43842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43842#issuecomment-427554951
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@samueldr thanks for the ping. We should definitly get the fixes in to 18.03.


@srhb How about just changing the PSU release to something like shown below? It is probably not the pretties we could come up with but that should get the job done.

```nix
{ callPackage, ... }@_args:
let
  drv = import ./jdk-linux-base.nix {
    productVersion = "8";
    patchVersion = "172";
    downloadUrl = http://www.oracle.com/technetwork/java/javase/downloads/jdk8-downloads-2133151.html;
    sha256.i686-linux = "0csskx8xis0dr1948j76fgrwwsj4gzdbjqfi7if4v4j62b9i0hqa";
    sha256.x86_64-linux = "0inkx73rwv7cvn9lqcr3hmnm0sr89h1fh29yamikb4dn02a0p818";
    sha256.armv7l-linux = "1576cb0rlc42dsnmh388gy1wjas7ac6g135s8h74x8sm4b56qpln";
    sha256.aarch64-linux = "0zpkmq8zxmpifawj611fg67srki63haz02rm6xwfc5qm2lxx5g6s";
    jceName = "jce_policy-8.zip";
    jceDownloadUrl = http://www.oracle.com/technetwork/java/javase/downloads/jce8-download-2133166.html;
    sha256JCE = "0n8b6b8qmwb14lllk2lk1q1ahd3za9fnjigz5xn65mpg48whl0pk";
  };
  args = removeAttrs _args ["callPackage"];
in
(callPackage drv args).overrideAttrs (attrs: {
  meta = attrs.meta // {
    knownVulnerabilities = [ "CVE-XXX-YYYYY" ];
  };
})
```
