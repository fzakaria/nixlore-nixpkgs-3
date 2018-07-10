From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel-deps: init at 2018-05-31
Date: Tue, 10 Jul 2018 04:34:01 +0000
Message-ID: <43018.c403697298@nixpkgs.nixlore.dev>
In-Reply-To: <43018@nixpkgs.nixlore.dev>
References: <43018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43018#issuecomment-403697298
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`enableNixHacks` does two things:

1. Makes Bazel assume the external workspaces are up to date by disabling the marker check.
2. Makes Bazel propagate environment variables by disabling environment sandboxing.

In this case neither was necessary, the external workspaces are up to date and pass the check, and the scala compilation does not use any environment variables from outside.

Before this PR the only derivation using `buildBazelPackage` was tensorflow, which is why the hacks weren't parametrised. It's possible once we build tensorflow from source without the wheel that derivation won't need the hacks at all.
