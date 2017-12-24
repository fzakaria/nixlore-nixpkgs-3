From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] Make cross compilation elegant
Date: Sun, 24 Dec 2017 23:40:05 +0000
Message-ID: <26805.c353807675@nixpkgs.nixlore.dev>
In-Reply-To: <26805@nixpkgs.nixlore.dev>
References: <26805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26805#issuecomment-353807675
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ttuegel there's 3 `propagatedNativeBuildInputs` usages by KDE. I think they all should be `propagatedBuildInputs` instead can you confirm for me that those deps are run-time, not build-time deps?

I changed the kdoctools one already as that seemed very clear cut: Perl is a run-time dependency of `kdoctools`, but `kdoctools` should be almost exclusively used as a build-time dependency.
