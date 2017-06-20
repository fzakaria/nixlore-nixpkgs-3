From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Cygwin fixes
Date: Tue, 20 Jun 2017 18:45:41 +0000
Message-ID: <26021.c309851855@nixpkgs.nixlore.dev>
In-Reply-To: <26021@nixpkgs.nixlore.dev>
References: <26021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26021#issuecomment-309851855
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 it looks like a lot of the changes come from things like `postPatch = optionalString isCygwin "foo"` where postPatch is now "" instead of null.

This seems to be a common pattern for other platforms, and the only way I can think of to fix it is by introducing null, or by using `// optionalAttrs`.  Both of those could cause problems when someone wants to add cases.

Can you think of a better way?  Should I just move this to staging?
