From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cc-wrapper: improve response file parsing speed
Date: Fri, 30 Jun 2017 22:00:23 +0000
Message-ID: <26974.c312382078@nixpkgs.nixlore.dev>
In-Reply-To: <26974@nixpkgs.nixlore.dev>
References: <26974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26974#issuecomment-312382078
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had not considered that C++ toolchain is not available as soon as C toolchain is. I appreciate the work you did to integrate compiled rsp parser into bootstrap process, thank you! Yet `parseResponseFile.c` and `expandResponseParams()` could be much simpler, so I suggest that you replace them with my implementation, which is now in C.
