From: "aneeshusa" <aneeshusa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add .overrideDerivation and .overrideAttrs to packages created with callPackages
Date: Tue, 03 Jan 2017 21:44:57 +0000
Message-ID: <18455.c270233619@nixpkgs.nixlore.dev>
In-Reply-To: <18455@nixpkgs.nixlore.dev>
References: <18455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18455#issuecomment-270233619
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar, this doesn't add `overrideDerivation` directly but goes though `makeOverridable`, which adds `override`, `overrideDerivation`, and `overrideAttrs`, so that should already work. (`overrideAttrs` currently doesn't show up on the GitHub diff because this PR is old but is present if you look on the master branch.)
