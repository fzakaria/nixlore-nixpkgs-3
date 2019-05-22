From: "tadfisher" <tadfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] androidStudioPackages: prefix PATH rather than replacing
Date: Wed, 22 May 2019 21:13:52 +0000
Message-ID: <61839.c494975555@nixpkgs.nixlore.dev>
In-Reply-To: <61839@nixpkgs.nixlore.dev>
References: <61839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61839#issuecomment-494975555
X-GitHub-Login: tadfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see. I'm using this with the `passthru.wrapper` derivation because I install the Android SDK components separately from Studio, so I have no need for the FHS environment.

Perhaps an interim solution could be an `extraPaths` parameter for the FHS env, in addition to this fix? I would really enjoy continuing to avoid the FHS environment, personally.
