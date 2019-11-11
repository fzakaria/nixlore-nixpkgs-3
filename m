From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [RFC] fetchFromGitHub for release archives
Date: Mon, 11 Nov 2019 08:29:01 +0000
Message-ID: <16513.c552342207@nixpkgs.nixlore.dev>
In-Reply-To: <16513@nixpkgs.nixlore.dev>
References: <16513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16513#issuecomment-552342207
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closing for now.
The current situation is that:
* `fetchurl` should be used for stable GH _release_ assets ; `fetchzip` can also be used is one wants to use its `postFetch` hook as seen in many fixed-output derivations.
* `fetchFromGitHub` or `fetchzip` should be used on GH _archives_ depending on personal preferences and features (the former allows to fetch git submodules).
