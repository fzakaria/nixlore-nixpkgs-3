From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add libcxxStdenv attribute to recent llvm package sets
Date: Wed, 26 Oct 2016 15:46:57 +0000
Message-ID: <19859.c256390205@nixpkgs.nixlore.dev>
In-Reply-To: <19859@nixpkgs.nixlore.dev>
References: <19859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19859#issuecomment-256390205
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's still the ongoing mystery of why it works on Darwin :) perhaps it's
because we use extraBuildInputs to inject libcxx?
On Wed, Oct 26, 2016 at 07:39 Bruno Bzeznik notifications@github.com
wrote:

> OK, then, so there's no bug into llvm... it's normal when we use
> "-isystem".
> This threads explains why:
> http://stackoverflow.com/questions/37218953/isystem-on-a-system-include-directory-causes-errors
> So, I tested replacing -isystem by -I into $NIX_CXXSTDLIB_COMPILE, and
> guess what... boost compiles like a charm...
> 
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/19859#issuecomment-256322508, or mute
> the thread
> https://github.com/notifications/unsubscribe-auth/AAAKP8z_ZU0Ke6LVLn8vq-v-vZjecNONks5q3zvhgaJpZM4KgDpl
> .
