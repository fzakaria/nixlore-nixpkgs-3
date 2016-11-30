From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fatal error: 'CoreFoundation/CFAttributedString.h' file not found
Date: Wed, 30 Nov 2016 00:12:38 +0000
Message-ID: <13778.c263742160@nixpkgs.nixlore.dev>
In-Reply-To: <13778@nixpkgs.nixlore.dev>
References: <13778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13778#issuecomment-263742160
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@johbo I think the issue is that we are providing two versions of CoreFramework.framework. ~I think we always want cf-private to be after cf.~

Do you know if that -ObjC is needed? It seems like it shouldn't be there especially when you're compiling .c files.
