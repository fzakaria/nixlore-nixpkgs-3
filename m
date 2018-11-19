From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bazel: shrink output size / closure
Date: Mon, 19 Nov 2018 04:09:59 +0000
Message-ID: <43813.c439766172@nixpkgs.nixlore.dev>
In-Reply-To: <43813@nixpkgs.nixlore.dev>
References: <43813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43813#issuecomment-439766172
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that at the moment Bazel still builds without the embedded jdk by default, so the first step for not having the jdk in the closure would be to change the Bazel derivation to use the target of Bazel with the embedded jdk: https://github.com/bazelbuild/bazel/blob/3dd1309d04621df185cf630b65d4da10715ee768/compile.sh#L95
