From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] macvim: 8.2.319 -> 8.2.539
Date: Sun, 19 Apr 2020 03:43:13 +0000
Message-ID: <85321.c616020400@nixpkgs.nixlore.dev>
In-Reply-To: <85321@nixpkgs.nixlore.dev>
References: <85321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85321#issuecomment-616020400
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since `xcbuild` has too many issues to use, I went ahead and pushed a commit that gets rid of the fake libSystem header and instead just strips all the Nix linker paths for OS libraries out of LDFLAGS. This means we're doubling down on using Xcode's SDK to compile, but that's what we've mostly been doing this whole time, and this should prevent future Xcode versions from breaking the package again.
