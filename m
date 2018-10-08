From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wxmac fails to build due to missing CF functions
Date: Mon, 08 Oct 2018 19:32:46 +0000
Message-ID: <48065.c427953174@nixpkgs.nixlore.dev>
In-Reply-To: <48065@nixpkgs.nixlore.dev>
References: <48065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48065#issuecomment-427953174
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's very annoying! There has been a recent update of CF by @copumpkin that uses CF from https://github.com/apple/swift-corelibs-foundation. Apparently they don't implement these deprecated APIs.  We should be able to patch it to fix these references and use updated APIs.

For now though you will probably be stuck on 18.03 or 18.09 if you need wxmac.
