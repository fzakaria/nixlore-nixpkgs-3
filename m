From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos timezone: set /etc/timezone which is needed by python
Date: Tue, 29 Mar 2016 09:56:33 +0000
Message-ID: <14285.c202812931@nixpkgs.nixlore.dev>
In-Reply-To: <14285@nixpkgs.nixlore.dev>
References: <14285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14285#issuecomment-202812931
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get your point about wanting to minimize global state, but we are already creating /etc/localtime which is "global timezone state" and this is just another way to represent the same thing for applications that for some reason do not use /etc/localtime. We are not polluting anything or adding any hidden depedencies.
