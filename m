From: "B4dM4n" <B4dM4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: make symlinks that refer to the same output relative
Date: Tue, 26 Nov 2019 13:14:29 +0000
Message-ID: <74253.r322956764@nixpkgs.nixlore.dev>
In-Reply-To: <74253@nixpkgs.nixlore.dev>
References: <74253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74253#pullrequestreview-322956764
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The concept sounds nice, but I found two issues in the bash script.

> Are there valid use cases where this is not desirable? I was thinking of providing an escape hatch if there are any...

I can definitely see issues with scripts that expect an absolute path from `readlink` and will be broken by this change, so being able to disable this hook would be nice.
