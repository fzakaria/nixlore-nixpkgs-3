From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix pkgs.biber on Darwin
Date: Tue, 28 May 2019 13:59:25 +0000
Message-ID: <35477.c496528784@nixpkgs.nixlore.dev>
In-Reply-To: <35477@nixpkgs.nixlore.dev>
References: <35477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35477#issuecomment-496528784
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@boronine 
First of all, thank you for working on this.

> Con: need to rebuild everything, I'm not sure how to test this or verify apart from code review

Single time rebuild is not an issue, especially if it is limited to perl related stuff. This can be tested by building a few packages and comparing the build outputs to the original. This will be also built on Hydra and if there is a major breakage that will be visible. So there is no downside here actually.

> Con: code duplication in two builder files

Even if solution 1 would be merged, I'm pretty sure someone soon would pick up the work on deduplication of those builders to get it into the shape of solution 2 for the reason described above.
