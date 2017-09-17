From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dmd & ldc: Fix bootstrap dmd to build with sandboxing of nixUnstable and fix dmd to build on Darwin; Disable check phases of dmd and ldc because of sandboxing problem
Date: Sun, 17 Sep 2017 07:38:55 +0000
Message-ID: <29469.c330027114@nixpkgs.nixlore.dev>
In-Reply-To: <29469@nixpkgs.nixlore.dev>
References: <29469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29469#issuecomment-330027114
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think there were some similar ideas at least, but nothing really got implemented.  One could also simulate that simply by splitting into multiple derivations &ndash; first would do the build and output the intermediate files, then you could run the checks in another one.  (That would also have the advantage of not having to rebuild if you just want to tweak something in the check phase.)
