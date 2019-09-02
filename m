From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nvidia module: set LD_LIBRARY_PATH
Date: Mon, 02 Sep 2019 18:07:02 +0000
Message-ID: <67893.c527216711@nixpkgs.nixlore.dev>
In-Reply-To: <67893@nixpkgs.nixlore.dev>
References: <67893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67893#issuecomment-527216711
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suggest that this is merged only to 19.09 and without reverting the CUDA fixes. This would fix the immediate 19.09 issues and leave the most freedom to decide how to proceed - by still having the fixes in 19.09, if the `LD_LIBRARY_PATH` is not reintroduced in master and therefore is not present in the next release after 19.09, applications in user environments will not break after an upgrade doe to disappearance of `LD_LIBRARY_PATH`.
