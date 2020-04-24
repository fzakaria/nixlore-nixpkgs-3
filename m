From: "sugar700" <sugar700@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mosh fails to build when installing bash completions
Date: Fri, 24 Apr 2020 06:38:48 +0000
Message-ID: <85893.c618831643@nixpkgs.nixlore.dev>
In-Reply-To: <85893@nixpkgs.nixlore.dev>
References: <85893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85893#issuecomment-618831643
X-GitHub-Login: sugar700
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think removing this patch was correct, as the functionality introduced in that patch was added to `bash-completion` 2.10, however a program needs to define `datadir` instead of `prefix` when reading `completionsdir` variable, which may necessitate patches (which could be upstreamed).

It's unfortunate that the upstream decided on different approach than what was done previously, but trying to preserve the old behaviour would cause more issues in long-term. Let's not overcomplicate things when some of upstream projects already have code that uses `datadir` when using `bash-completions` >= 2.10.

I imagine this is the line that needs changing: https://github.com/mobile-shell/mosh/blob/0cc492dbae2f6aaef9a54dc2a8ba3222868b150f/configure.ac#L516
