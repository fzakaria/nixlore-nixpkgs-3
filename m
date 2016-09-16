From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_mptcp: fix config options broken by b4a4a63cc4ed8ebd8c1fbbfb3b89a408e907045a
Date: Fri, 16 Sep 2016 18:06:50 +0000
Message-ID: <18659.c247668386@nixpkgs.nixlore.dev>
In-Reply-To: <18659@nixpkgs.nixlore.dev>
References: <18659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18659#issuecomment-247668386
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was wondering how this had worked before, given that the current nixexpr would literally answer `"default"` (with the quotes) to the kconfig program... but apparently that is due to `DEFAULT_MPTCP_PM` and `DEFAULT_MPTCP_SCHED` not being user-selectable options so it never asks those questions. I guess they still are useful to keep as assertions...
