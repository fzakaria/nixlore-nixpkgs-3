From: "kamilchm" <kamilchm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Java packages
Date: Wed, 16 Nov 2016 08:24:03 +0000
Message-ID: <20444.c260883208@nixpkgs.nixlore.dev>
In-Reply-To: <20444@nixpkgs.nixlore.dev>
References: <20444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20444#issuecomment-260883208
X-GitHub-Login: kamilchm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just an idea. It would be nice if `fetchMaven` could use attribute names from maven space, like:

```
fetchMaven rec {
  version = "2.4";
  artifactId = "maven-install-plugin";
  groupId = "org.apache.maven.plugins";
...
```

instead of:

```
fetchMaven rec {
  version = "2.4";
  baseName = "maven-install-plugin";
  package = "/org/apache/maven/plugins";
...
```
