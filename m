From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Handle -nostdinc++ properly in cc-wrapper.sh
Date: Tue, 16 Aug 2016 08:41:55 +0000
Message-ID: <17769.c240039439@nixpkgs.nixlore.dev>
In-Reply-To: <17769@nixpkgs.nixlore.dev>
References: <17769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17769#issuecomment-240039439
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's because we don't handle `-nostdinc` and `-nostdinc++` in the wrapper (if I understood the problem correctly), which should be fixed anyway. Try [this patch](https://github.com/abbradar/nixpkgs/commit/9b1c5cdee533841d3dde070f9973102a2969fb9c).
