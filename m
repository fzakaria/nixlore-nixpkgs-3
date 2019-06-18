From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazelisk: 0.0.4 -> 0.0.7
Date: Tue, 18 Jun 2019 11:57:46 +0000
Message-ID: <63217.c503072410@nixpkgs.nixlore.dev>
In-Reply-To: <63217@nixpkgs.nixlore.dev>
References: <63217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63217#issuecomment-503072410
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like we should to tweak things to not link to the system libraries?

`bazelisk` basically downloads and uses the released binaries from bazel, it doesn't work on NixOS because we don't have the dynamic linker in the same path; but works on darwin and other linux distributions.
I'd merge this PR as is, because tweaking it would be a futile task
