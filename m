From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Bazel 0.21.0
Date: Thu, 10 Jan 2019 11:15:43 +0000
Message-ID: <53412.c453060318@nixpkgs.nixlore.dev>
In-Reply-To: <53412@nixpkgs.nixlore.dev>
References: <53412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53412#issuecomment-453060318
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding `java_runtime` does work, but has the same effect as just using `@local_jdk//:jdk`, leading back to the same build failure. The solution was to add `unzip` to `defaultShellPath` in addition to `nativeBuildInputs`.

@GrahamcOfBorg build bazel
