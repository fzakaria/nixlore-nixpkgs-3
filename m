From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] softether module: fix dataDir option
Date: Fri, 23 Feb 2018 10:54:00 +0000
Message-ID: <35343.c367977061@nixpkgs.nixlore.dev>
In-Reply-To: <35343@nixpkgs.nixlore.dev>
References: <35343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35343#issuecomment-367977061
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Softether uses a `-m64`, which is a x86-only option. Removing this could be an easy patch, but there might be other parts that do not work out of the box. I would disable aarch64 support in the latter case.
