From: "mdaiter" <mdaiter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencv 3.1.0: add patch fixing python use of FlannBasedMatcher.add
Date: Tue, 13 Dec 2016 10:11:28 +0000
Message-ID: <21086.c266698920@nixpkgs.nixlore.dev>
In-Reply-To: <21086@nixpkgs.nixlore.dev>
References: <21086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21086#issuecomment-266698920
X-GitHub-Login: mdaiter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@risicle , could you make a conditional to check if Python support is selected, and if so, then you apply this patch?
I should also probably do the same with my CUDA patches.
This is to ensure, as @viric stated, that we don't pull in patches that the end user doesn't need. We shouldn't have to download/apply patches that won't affect the experience or the quality of the final product for the end-user.

Something like this is what I had on mind: https://github.com/NixOS/nixpkgs/pull/21116

@viric , comments on finalising this merge?
