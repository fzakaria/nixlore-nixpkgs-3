From: "chpatrick" <chpatrick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make gcc5 a nativeBuildInput for OpenCV.
Date: Fri, 28 Jul 2017 15:46:06 +0000
Message-ID: <27694.c318689006@nixpkgs.nixlore.dev>
In-Reply-To: <27694@nixpkgs.nixlore.dev>
References: <27694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27694#issuecomment-318689006
X-GitHub-Login: chpatrick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If `build=host`, then `buildInputs`=`nativeBuildInputs`.

> Absent enforcement, it makes no difference except for cross compilation.

If you're building for the exact same architecture but a different physical machine, I don't believe that's considered cross compilation. However, `buildInputs` end up in your run-time closure and `nativeBuildInputs` don't, so I don't think it's correct to say that it's the same.

This means that in the the most common case where you aren't cross compiling, `buildInputs` and `nativeBuildInputs` are somewhat misleading names because the actual difference is whether they're build-time or run-time dependencies. This is why I think they're confusingly named and lead to unnecessary dependencies.
