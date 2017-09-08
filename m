From: "timor" <timor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages: undefine LD per default in builder
Date: Fri, 08 Sep 2017 22:45:50 +0000
Message-ID: <29128.c328231041@nixpkgs.nixlore.dev>
In-Reply-To: <29128@nixpkgs.nixlore.dev>
References: <29128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29128#issuecomment-328231041
X-GitHub-Login: timor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In a recent example (Slic3r, was not a perlPackage package though) there was the same symptom, and the fix was making sure that LD was eventually resolved to g++.  As far as I can tell, the perl build process takes care that the correct linker command is chosen.  Thus I think that unsetting LD may be more general.
