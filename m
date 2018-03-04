From: "sjau" <sjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flexget: 2.10.82 -> 2.12.8
Date: Sun, 04 Mar 2018 14:16:39 +0000
Message-ID: <35557.c370232506@nixpkgs.nixlore.dev>
In-Reply-To: <35557@nixpkgs.nixlore.dev>
References: <35557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35557#issuecomment-370232506
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upon further investigation, the problem with the 500 shows is becuase of SQLite limitations. By default it allows only 1000 max variables (and a problem with the current flexget code fills that with 500 shows).

Other distros do set significantly higher default value for max vars. Hence I made a PR: https://github.com/NixOS/nixpkgs/pull/36293
