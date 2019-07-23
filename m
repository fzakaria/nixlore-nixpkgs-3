From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: language package management tooling missing hashes
Date: Tue, 23 Jul 2019 16:36:21 +0000
Message-ID: <65275.c514288041@nixpkgs.nixlore.dev>
In-Reply-To: <65275@nixpkgs.nixlore.dev>
References: <65275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65275#issuecomment-514288041
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also there's one other option that's variation of fake registry option described above:

**Recording/Caching http proxy**

You redirect all requests of LPM through local http proxy. This proxy records all requests and transforms in a way that can be later used for reply during installation process. The problem is that package manager not only loads tar archives and git repos, but also makes api requests to something like npm. You need to make response transformations that are specific to each package manager, but the whole service could be generalized with plugins.

During installation process you start proxy again with generated configuration from first step as an input.

The benefit is that you now no longer require fake registry for every package manager but you have more generalized solution.
