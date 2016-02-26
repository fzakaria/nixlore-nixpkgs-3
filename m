From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fixes default pager environment
Date: Fri, 26 Feb 2016 11:06:32 +0000
Message-ID: <13470.c189223115@nixpkgs.nixlore.dev>
In-Reply-To: <13470@nixpkgs.nixlore.dev>
References: <13470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13470#issuecomment-189223115
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is that there are programs that:
- do the wrong thing if `PAGER=less` (current `man` in NixOS)
- do the wrong thing if `PAGER='less -R'` (#13436)
- cause unexpected behavioral differences if `PAGER=less LESS=-R` (git)

I guess we have to start patching at least one of them....
