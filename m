From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Document propagatedBuildInputs
Date: Mon, 22 Jul 2019 08:13:15 +0000
Message-ID: <65242.c513688655@nixpkgs.nixlore.dev>
In-Reply-To: <65242@nixpkgs.nixlore.dev>
References: <65242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65242#issuecomment-513688655
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Derivations in `propagatedBuildInputs` are add to the `buildInputs` of any reverse dependency. This can be convenient when you know that any reverse dependency always needs a certain dependency. We typically try to use this only when really needed.
