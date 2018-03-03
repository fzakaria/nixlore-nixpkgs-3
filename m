From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add enableIfSupported helper
Date: Sat, 03 Mar 2018 16:00:54 +0000
Message-ID: <36226.c370158211@nixpkgs.nixlore.dev>
In-Reply-To: <36226@nixpkgs.nixlore.dev>
References: <36226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36226#issuecomment-370158211
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I want all that to be eventually composable.

We already ask package maintainers to split things in all this range from `buildInputs` to `propagatedBuildNativeInputs` etc. I want to be able to write something like `buildInputs=[ opencv (propagated (enableIfSupported (alsoNative pkgconfig))) ];` to replace multiplicative combinatorial explosion with an additive one. I do want to have an option to do this without splitting the list of inputs into a lot of lists.
