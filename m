From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python.pkgs.{tensorflow,tensorflow-estimator,tensorflow-tensorboard}-2: Init at 2.0.0
Date: Fri, 27 Mar 2020 18:48:45 +0000
Message-ID: <83518.r383112410@nixpkgs.nixlore.dev>
In-Reply-To: <83518@nixpkgs.nixlore.dev>
References: <83518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83518#pullrequestreview-383112410
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I don't think the versioned packages aside from tensorflow should be exposed. Instead, offer a single attribute for each package (`tensorflow-estimator`, `tensorflow-tensorboard`) that will depend on `tensorflow` attribute. Using a different version of `tensorflow` (and dependents) is a matter of overriding the package set to select the `tensorflow` version.
