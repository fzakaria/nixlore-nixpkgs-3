From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazelisk: 0.0.4 -> 0.0.7
Date: Tue, 18 Jun 2019 14:22:41 +0000
Message-ID: <63217.c503158209@nixpkgs.nixlore.dev>
In-Reply-To: <63217@nixpkgs.nixlore.dev>
References: <63217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63217#issuecomment-503158209
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Looks like we should to tweak things to not link to the system libraries?
> 
> `bazelisk` basically downloads and uses the released binaries from bazel, it doesn't work on NixOS because we don't have the dynamic linker in the same path; but works on darwin and other linux distributions.
> I'd merge this PR as is, because tweaking it would be a futile task

I'm not sure it's even worth it to go ahead and patch Bazel for NixOS, as we already have `bazel` built from source. I'll merge the PR as-is since this is just an update. @elasticdog please open an issue so we can discuss this further.
