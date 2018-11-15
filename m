From: "1pakch" <1pakch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: numpy built against buggy OpenBLAS in 18.09 - should we follow numpy builds?
Date: Thu, 15 Nov 2018 17:26:28 +0000
Message-ID: <50407.c439121984@nixpkgs.nixlore.dev>
In-Reply-To: <50407@nixpkgs.nixlore.dev>
References: <50407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50407#issuecomment-439121984
X-GitHub-Login: 1pakch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't see how such system would help given that numpy was shipped with buggy OpenBLAS in the current setup. If numpy test suite did not indicate any problems the hypothetical system that you suggest won't help. If there were failures but they were ignored there was a human who decided that the failures don't matter.

The thorough testing that you are suggesting is already done by the numpy team. The issue is that numpy is not the only package in nixpkgs and keeping OpenBLAS in line with the version used by numpy might not suit everyone. The question is rather how OpenBLAS versions with known threading problems ended up in stable?
