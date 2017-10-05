From: "jyp" <jyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.tensorflow: repair cuda-dependent variant
Date: Thu, 05 Oct 2017 11:42:25 +0000
Message-ID: <30058.c334440119@nixpkgs.nixlore.dev>
In-Reply-To: <30058@nixpkgs.nixlore.dev>
References: <30058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30058#issuecomment-334440119
X-GitHub-Login: jyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@abbradar adding both to the rpath actually did not work. Apparently this is due to a quirk in the pre-built tensorflow wheel. The `symlinkJoin` trick was found by @TravisWhitaker  https://github.com/NixOS/nixpkgs/issues/29575
