From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pythonPackages.deeplabcut: init at 2.1.6
Date: Thu, 02 Apr 2020 17:47:24 +0000
Message-ID: <61253.c608005417@nixpkgs.nixlore.dev>
In-Reply-To: <61253@nixpkgs.nixlore.dev>
References: <61253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61253#issuecomment-608005417
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> my guess is it's hardware dependent

This is, actually, an important bit of information. It is, probably, outside of scope of this PR to fix this, but maybe we should mention this in a comment, so that a next person with an older cpu will not remove it. It would not hurt to move it inside the definition of `imgaug` something like `doInstallCheck = lib.hasPrefix "mkl" blas.name;`, so that this bug will be worked around for more users and will get more visible.
