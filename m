From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] soapysdr+plugins: init at 0.6.1
Date: Thu, 26 Apr 2018 08:16:43 +0000
Message-ID: <39504.c384554075@nixpkgs.nixlore.dev>
In-Reply-To: <39504@nixpkgs.nixlore.dev>
References: <39504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39504#issuecomment-384554075
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess this line causes the error on aarch64:
`/build/source/src/backend/viterbi_spiral.c:23:10: fatal error: emmintrin.h: No such file or directory
 #include <emmintrin.h>`
According to hydra `welle-io` never built successfully on aarch64. I'll just remove the architecture from the meta tags.
