From: "gilligan" <gilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: refactor build
Date: Sun, 30 Oct 2016 17:38:56 +0000
Message-ID: <19973.c257165615@nixpkgs.nixlore.dev>
In-Reply-To: <19973@nixpkgs.nixlore.dev>
References: <19973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19973#issuecomment-257165615
X-GitHub-Login: gilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did some more changes: 
- I am passing `disableNpm` to be more explicit. Currently no need for other configure flags customizations anyway
- I actually can't remove python2 from the buildInputs since it is always needed for building regardless of inclusion or exclusion of npm
