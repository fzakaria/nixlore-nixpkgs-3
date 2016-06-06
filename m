From: "mboes" <mboes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskell.lib.buildStackProject: allow passing in a custom GHC version.
Date: Mon, 06 Jun 2016 11:31:21 +0000
Message-ID: <15989.c223933800@nixpkgs.nixlore.dev>
In-Reply-To: <15989@nixpkgs.nixlore.dev>
References: <15989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15989#issuecomment-223933800
X-GitHub-Login: mboes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Option (2) breaks backwards compatibility. Which is why I did it the other way. And also for consistency: `buildPythonPackage` et al similarly handle the compiler/runtime choice internally. It's not something the user should be adding to `buildInputs` herself.
