From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel-deps: init at 2018-05-31
Date: Sat, 07 Jul 2018 02:38:14 +0000
Message-ID: <43018.c403182962@nixpkgs.nixlore.dev>
In-Reply-To: <43018@nixpkgs.nixlore.dev>
References: <43018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43018#issuecomment-403182962
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I remember I saw this and thought it was suspicious: bazelbuild/bazel#4798.
That means that if one has built `bazel-deps` locally before, and the cache is reused, then the derivation will end up not having the source jars, and will not match the hash. I'm not sure where the cache would be reused from though, as the directory where nix builds is temporary isn't it?
