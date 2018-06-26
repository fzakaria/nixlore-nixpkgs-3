From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel: fix darwin
Date: Tue, 26 Jun 2018 16:46:32 +0000
Message-ID: <42609.c400384808@nixpkgs.nixlore.dev>
In-Reply-To: <42609@nixpkgs.nixlore.dev>
References: <42609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42609#issuecomment-400384808
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So we could just patch  https://github.com/bazelbuild/bazel/blob/09222fac7c8851d26e44e087a6beb4ce2ed5dc39/scripts/bootstrap/compile.sh#L316 

to always use the `xcode_locator_stub.sh`, even on darwin.
