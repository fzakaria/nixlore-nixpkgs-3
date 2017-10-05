From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.tensorflow: repair cuda-dependent variant
Date: Thu, 05 Oct 2017 11:22:11 +0000
Message-ID: <30058.c334436274@nixpkgs.nixlore.dev>
In-Reply-To: <30058@nixpkgs.nixlore.dev>
References: <30058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30058#issuecomment-334436274
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have access to my trusty nvidia yet, but the problem is that it cannot find the library at runtime, correct? If so, instead of using `symlinkJoin` you could just add both paths to `rpath` -- should be more clean.
