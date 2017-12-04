From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Jupyter Notebook has no kernels with Python 2
Date: Mon, 04 Dec 2017 15:01:32 +0000
Message-ID: <23855.c348987513@nixpkgs.nixlore.dev>
In-Reply-To: <23855@nixpkgs.nixlore.dev>
References: <23855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23855#issuecomment-348987513
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@yegle that's due to how you create your "environment". Where did you read to do it like this? During build-time all packages are there, but `buildEnv` does not create the necessary wrappers and therefore during runtime Python cannot find the required Python packages.
