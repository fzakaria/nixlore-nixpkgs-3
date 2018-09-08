From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mono-addins: fix build
Date: Sat, 08 Sep 2018 06:20:22 +0000
Message-ID: <46354.c419616996@nixpkgs.nixlore.dev>
In-Reply-To: <46354@nixpkgs.nixlore.dev>
References: <46354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46354#issuecomment-419616996
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pins the direct `mono` dependency to `mono48`, but `mono-addins -> gtk-sharp_2_0 -> mono`  still brings in `mono5`.  (I found out when investigating why this doesn't eval on aarch64). 
Can mono48 and mono5 be mixed at runtime? Did you test that  these addins actually work now?
