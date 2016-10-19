From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm_39: fix on darwin
Date: Wed, 19 Oct 2016 14:55:33 +0000
Message-ID: <19674.c254838084@nixpkgs.nixlore.dev>
In-Reply-To: <19674@nixpkgs.nixlore.dev>
References: <19674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19674#issuecomment-254838084
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@copumpkin I didn't realize it was significant so did not write a note about it, but without it there is a build failure when something tries to include `xpc.h`. I think the failure is towards the start of the build, so removing that input and building should reveal the problem within about 5-10 minutes.
