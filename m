From: "alexvorobiev" <alexvorobiev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: java from openjdk compaints about missing libxcb
Date: Wed, 22 May 2019 20:35:41 +0000
Message-ID: <61854.c494961980@nixpkgs.nixlore.dev>
In-Reply-To: <61854@nixpkgs.nixlore.dev>
References: <61854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61854#issuecomment-494961980
X-GitHub-Login: alexvorobiev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It turned out RHEL's profile scripts modified LD_LIBRARY_PATH which somehow confused openjdk from nixpkgs. Unsetting LD_LIBRARY_PATH prior to calling java solved the issue.
