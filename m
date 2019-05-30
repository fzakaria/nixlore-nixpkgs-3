From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkl: fix install_name on Darwin
Date: Thu, 30 May 2019 18:33:24 +0000
Message-ID: <57947.c497436277@nixpkgs.nixlore.dev>
In-Reply-To: <57947@nixpkgs.nixlore.dev>
References: <57947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57947#issuecomment-497436277
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apologies for taking a while to look at this @smaret!  

> The libmkl_cdft_core.dylib isn't in the derivation for Linux. Is it intended @bhipple? Should we also drop it for Darwin?

I'm not sure; I don't have access to a Darwin machine to test.  But if you don't need it then certainly we should drop it; this package is huge, which is why we have the fixed output derivation to avoid rebuilds whenever possible.
