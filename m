From: "cleverca22" <cleverca22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Zero Hydra Failures for release-16.03 branch
Date: Wed, 02 Mar 2016 11:30:19 +0000
Message-ID: <13559.c191195610@nixpkgs.nixlore.dev>
In-Reply-To: <13559@nixpkgs.nixlore.dev>
References: <13559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13559#issuecomment-191195610
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

multimc builds without any error on my end, when on the release-16.03 branch and all overrides disabled

aha, chroot builds break it

found and fixed, cmake was downloading .tar.gz files at buildtime, and when the chroot cut off network, it silently continued without the tar, and tried to patch the files the tar provided
