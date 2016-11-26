From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Emacs macport version fix
Date: Sat, 26 Nov 2016 01:30:16 +0000
Message-ID: <20706.c263037574@nixpkgs.nixlore.dev>
In-Reply-To: <20706@nixpkgs.nixlore.dev>
References: <20706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20706#issuecomment-263037574
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To be clear, the change here seems to work for me, but I want to make sure it is the entire intended change since the diagnosed problem is that we have 10.10 headers, but the expression still includes the `-DMAC_OS_X_VERSION_MAX_ALLOWED=1090` flag.

It looks like that flag isn't hurting anything at the moment, so I'm fine with merging, but maybe we should bump it just on principle?
