From: "wavewave" <wavewave@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ld on MacOS X 10.9 doesn't accept -E and -rpath options anymore
Date: Fri, 10 Jan 2014 15:18:03 +0000
Message-ID: <1157.c32035339@nixpkgs.nixlore.dev>
In-Reply-To: <1157@nixpkgs.nixlore.dev>
References: <1157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1157#issuecomment-32035339
X-GitHub-Login: wavewave
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nougad @peti @vcunat : I made ghc-7.6.3 buildable by hard-fixing mac os x platform to 10.9. Also, I remove additional -rpath to ghc path in NIX_LD_FLAGS which seems to be not required. At least, on my system (10.8 with Xcode 5), ghc and ghci seems to work. 

a22fa75e0683a150fb22b73137f73468d05de419

This is based on  f5a72128df12568f9751d87059c578dfedddab7c and  58f5dff22b7654a935b600b6b58d8065f938a18a
