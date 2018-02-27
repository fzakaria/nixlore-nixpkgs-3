From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: opencv3: pkg-config has a bogus path
Date: Tue, 27 Feb 2018 18:01:06 +0000
Message-ID: <35886.c368969483@nixpkgs.nixlore.dev>
In-Reply-To: <35886@nixpkgs.nixlore.dev>
References: <35886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35886#issuecomment-368969483
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ugh, same type of issue as in https://github.com/NixOS/nixpkgs/issues/35143. I wonder if we can validate the .pc files somehow, in the generic builder, to prevent issues like these. Iterate over standard .pc variables representing paths and check if they exist?
