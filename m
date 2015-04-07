From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: Don't fail if the default value of an option for the manual cannot be evaluated.
Date: Tue, 07 Apr 2015 16:48:02 +0000
Message-ID: <6218.c90642455@nixpkgs.nixlore.dev>
In-Reply-To: <6218@nixpkgs.nixlore.dev>
References: <6218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6218#issuecomment-90642455
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think it's a good solution to include or not modules based on the platform. Even if the default configuration doesn't work because dependency packages aren't supported, that doesn't stop anyone from using the nixos module in some other way that works. Also, we'll end up with a bunch of platform support information in nixos modules that is already present in nixpkgs (platform asserts).

Disclaimer: I've made this patch as a minimal change that fixes NixOS evaluation in ARM, I'm not interested in pursuing anything more complex.
