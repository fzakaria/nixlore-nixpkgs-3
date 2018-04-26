From: "timbertson" <timbertson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibc 2.27 breaks locale support
Date: Thu, 26 Apr 2018 11:16:32 +0000
Message-ID: <38991.c384603379@nixpkgs.nixlore.dev>
In-Reply-To: <38991@nixpkgs.nixlore.dev>
References: <38991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38991#issuecomment-384603379
X-GitHub-Login: timbertson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> people who use Nixpkgs on a host system other than NixOS may have different versions of the glibc locale installed in their system, so they'll probably end up having to set those version-specific environment variables to make everything work

nixpkgs ships a (seemingly) valid locale archive in `glibcLocales` which will always match the glibc version in nixpkgs. Couldn't we make that the primary locale by default, with a fallback for the user's system locale?
