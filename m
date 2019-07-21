From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] unzip: CVE-2019-13232 (release-19.03)
Date: Sun, 21 Jul 2019 09:59:56 +0000
Message-ID: <64910.c513540121@nixpkgs.nixlore.dev>
In-Reply-To: <64910@nixpkgs.nixlore.dev>
References: <64910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64910#issuecomment-513540121
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For unzipping sources we could have an unpatched variant that's explicitly chosen in the problematic cases. EDIT: but in general this CVE doesn't seem serious to me.

That would work for packages with ``fetchzip`` but would not fix ``haskellPackages.zip-archive`` which uses unzip for its tests. I have a commit in to disable the tests for that package, but just need someone to review/approve it. https://github.com/mmahut/nixpkgs/commit/d6059ae25c6a8e4f4191b568e74087640e07b93f
