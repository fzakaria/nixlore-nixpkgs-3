From: "elitak" <elitak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] factorio: download using token, not password
Date: Sat, 15 Sep 2018 02:25:03 +0000
Message-ID: <46586.c421524188@nixpkgs.nixlore.dev>
In-Reply-To: <46586@nixpkgs.nixlore.dev>
References: <46586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46586#issuecomment-421524188
X-GitHub-Login: elitak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fetchurl happily downloads the redirected login page on bad credentials, and the derivation then fails on the bad hash. I don't know how to avoid this easily, so I just put a shorter WARNING message in.

I will ask upstream to return 401 instead.
