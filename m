From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Shipping Security Updates
Date: Sat, 02 Apr 2016 13:43:53 +0000
Message-ID: <10851.c204719512@nixpkgs.nixlore.dev>
In-Reply-To: <10851@nixpkgs.nixlore.dev>
References: <10851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10851#issuecomment-204719512
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I modified the current set of patches, to include @vcunat suggestion of using `lib.all` instead of a fold function.

I also modified the test case which verifies that security updates are applied correctly, by checking the length of the `outPath` instead of checking the equality of the `name` attribute.  This is closer to the restrictions that we have with patching compiled programs.
