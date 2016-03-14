From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Expose arguments provided by callPackage on the derivation.
Date: Mon, 14 Mar 2016 19:10:04 +0000
Message-ID: <13890.c196479035@nixpkgs.nixlore.dev>
In-Reply-To: <13890@nixpkgs.nixlore.dev>
References: <13890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13890#issuecomment-196479035
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't really understand what this is needed for, […]

This is needed to extract a super set of the runtime dependencies of each package.

This solution (#10851) is not far from being ideal, and this is one of the choice I had to make to have a practical solution.  This is not ideal, as this would not capture any dependency which is not provided by `callPackage`.

> […] but in any case, won't adding more stuff to derivations make them even more memory-hungry? Ideally, we would get rid of the entire .override machinery.

Yes, I want to do that too after dealing with the security updates.  I have plans to get rid of the `.overideDerivation` and `.override` functions, but I think this is less urgent than having seamless security updates.
