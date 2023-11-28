From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bazel fails to execute in a project containing a .bazelversion file
Date: Tue, 28 Nov 2023 15:41:11 +0000
Message-ID: <80950.c1830117507@nixpkgs.nixlore.dev>
In-Reply-To: <80950@nixpkgs.nixlore.dev>
References: <80950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80950#issuecomment-1830117507
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That's promising news, Claudio. Do you know of anything that changed that would have led to this working now when it didn't before?

No, I don't know. AFAICS, the wrapper script is looking for an executable `bazel-${bazel_version}-${os_arch_suffix}` inside of the scripts' directory. As soon as that exists, no further version checking (ie. no `bazel --version` call) is done.

Can you still reproduce this issue?
