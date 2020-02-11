From: "hlolli" <hlolli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lumo 1.9.0 -> 1.10.1 plus darwin support
Date: Tue, 11 Feb 2020 19:31:09 +0000
Message-ID: <59414.c584810613@nixpkgs.nixlore.dev>
In-Reply-To: <59414@nixpkgs.nixlore.dev>
References: <59414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59414#issuecomment-584810613
X-GitHub-Login: hlolli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem seems to be purely due to clojure, adding this check to interpreters/clojure/default.nix

```
doInstallCheck = true;
  installCheckPhase = ''
   CLJ_CONFIG=`pwd` CLJ_CACHE=$tmp $out/bin/clojure -Spath
  '';
```

causes

```
Error building classpath. Failed to read artifact descriptor for org.clojure:clojure:jar:1.10.1
org.eclipse.aether.resolution.ArtifactDescriptorException: Failed to read artifact descriptor for org.clojure:clojure:jar:1.10.1
```

I think the best way to solve it is by providing the clojure binary an environment where it has access to all its runtime jar deps. This is easy to do, and they do provide deps.edn which clojure reads from on each invocation.
