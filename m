From: "hlolli" <hlolli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add fetchclojar
Date: Sun, 22 Jul 2018 17:29:14 +0000
Message-ID: <43930.c406883352@nixpkgs.nixlore.dev>
In-Reply-To: <43930@nixpkgs.nixlore.dev>
References: <43930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43930#issuecomment-406883352
X-GitHub-Login: hlolli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok I can safely close this PR. But would want to add that, fetchMavenArtifact is missing a classifier option.

I hit this example

https://github.com/google/guice/wiki/Guice40

Where I had locally guice-4.0-no_aop.jar but fetchMavenArtifact defaulted to guice-4.0.jar, so the checksums weren't matching. I guess it makes sense to make PR on fetchMavenArtifact for an extra `extension` parameter?
