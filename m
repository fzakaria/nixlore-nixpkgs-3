From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mkl: init at 2019.0.117
Date: Wed, 26 Sep 2018 20:30:55 +0000
Message-ID: <47182.c424859204@nixpkgs.nixlore.dev>
In-Reply-To: <47182@nixpkgs.nixlore.dev>
References: <47182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47182#issuecomment-424859204
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Good idea! Couldn't we do that locally to avoid duplication in the local store without involving the binary cache?

My point was that Hydra would cache the fixed-output derivation once per version (rather than once per stdenv/openmp rebuild), but yes, this will also be space-efficient with `preferLocalBuild = true;`.
