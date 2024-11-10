From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Derivations using maven are not deterministic
Date: Sun, 10 Nov 2024 21:30:49 +0000
Message-ID: <25686.c2466935218@nixpkgs.nixlore.dev>
In-Reply-To: <25686@nixpkgs.nixlore.dev>
References: <25686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25686#issuecomment-2466935218
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The non-reproducible timestamp default was changed upstream and will not longer be set by default in Maven v4 (https://issues.apache.org/jira/browse/MNG-8258). In the meantime, we could potentially add the following to `pom.xml` automatically using `xmlstarlet` (assuming it is not already set by the package's upstream):
```xml
       <properties>
         <!-- Set the output timestamp to the first second of 1980 for reproducibility -->
         <!-- (ZIP (and by extension, JAR) doesn't support dates before 1980) -->
         <project.build.outputTimestamp>1980-01-01T00:00:00Z</project.build.outputTimestamp>
       </properties>
```
