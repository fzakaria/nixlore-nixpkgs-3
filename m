From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.pybase64: init at 0.2.1
Date: Tue, 06 Feb 2018 06:08:40 +0000
Message-ID: <34589.c363320977@nixpkgs.nixlore.dev>
In-Reply-To: <34589@nixpkgs.nixlore.dev>
References: <34589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34589#issuecomment-363320977
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda so, yielding warnings (in this case because of a deprecation by the package author) causes our builds to fail? oO

For me it seems weird to me to break a build because of warnings (in this case because of a deprecation warning due to a deprecated package which is something that happens from time to time), but @FRidh might know more about this.

However if there's no simple workaround to keep the deprecation warning without breaking the build I'd rather drop the warning for now as I think that patching the `parameterized` package in order to look like `nose-parameterized` is IMO not a better solution since we just patch around to satisfy some minor warnings.
