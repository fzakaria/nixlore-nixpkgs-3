From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs expression broken by python package `uncompyle6`
Date: Sun, 02 Oct 2016 12:24:22 +0000
Message-ID: <19160.c250968749@nixpkgs.nixlore.dev>
In-Reply-To: <19160@nixpkgs.nixlore.dev>
References: <19160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19160#issuecomment-250968749
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, this actually breaks `pythonPackages.hypothesis`. Looks like the first part of the update (`mccabe`) was tested fine, and the hypothesis update was committed wrong with wrong `git add -i` — probably the mistake was made _after_ testing…
