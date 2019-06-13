From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bazel: building java targets fails because bazel downloads ijar binary
Date: Thu, 13 Jun 2019 17:54:49 +0000
Message-ID: <63096.c501812885@nixpkgs.nixlore.dev>
In-Reply-To: <63096@nixpkgs.nixlore.dev>
References: <63096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63096#issuecomment-501812885
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suspect it's coming from [here](https://github.com/bazelbuild/bazel/blob/0eec69305943bb656da9a246654b04f68ba272d8/tools/jdk/BUILD.java_tools#L314-L320) which is called from [here](https://github.com/bazelbuild/bazel/blob/0eec69305943bb656da9a246654b04f68ba272d8/tools/jdk/BUILD.java_tools#L21). The [absolute_javabase](https://github.com/bazelbuild/bazel/blob/cfc6800c64bc97f433e602d0e9d0753b3036502e/tools/jdk/BUILD#L67-L75) java_runtime defines `java_home` but not the `ijar` target.
