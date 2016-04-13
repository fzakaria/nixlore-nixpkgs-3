From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Glib-alike packages with lib/pkgname/include/pkgnameconfig.h are splitted the wrong way
Date: Wed, 13 Apr 2016 23:36:29 +0000
Message-ID: <14673.c209689987@nixpkgs.nixlore.dev>
In-Reply-To: <14673@nixpkgs.nixlore.dev>
References: <14673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14673#issuecomment-209689987
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I've found an issue -- those headers are used by some internal Glib stuff too. My new strategy is just symlinking `$out/lib/pkgname` to `$dev/lib/pkgname`.
