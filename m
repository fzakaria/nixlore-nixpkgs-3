From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bazel-deps 2019-02-01 is broken
Date: Tue, 26 Feb 2019 01:16:38 +0000
Message-ID: <56389.c467252048@nixpkgs.nixlore.dev>
In-Reply-To: <56389@nixpkgs.nixlore.dev>
References: <56389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56389#issuecomment-467252048
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The bazel derivations are split into two parts: one part does all the downloading, and has a fixed output, the other does the build without any downloads, and is not fixed output.

Something is wrong with how it works because it's trying to download something during that second part.
