From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: introduce isBootstrap for conditionals
Date: Fri, 13 Jul 2018 18:36:35 +0000
Message-ID: <43439.c404917769@nixpkgs.nixlore.dev>
In-Reply-To: <43439@nixpkgs.nixlore.dev>
References: <43439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43439#issuecomment-404917769
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we avoid generic conditionals like this as much as possible. I’m worried that this could be abused too easily (of course something similar is already basically being used for a few things through ```boot``` attributes). I feel like the best thing to do is to provide very specific flags like ```enableSSL``` in curl, ```usePython``` in cmake, or ```onlyHeaders``` in Linux. This is easier to understand than something vague like ```isBootstrap```. Then the stdenv would set these in an override or similar. It could also be reusable outside of the stdenv.

Maybe there are good uses of this though. @lnl7 do you have a specific place where this could be used? I guess it may be better than things there now like cmakeBoot, fetchurlBoot, etc.

/cc @ericson2314
