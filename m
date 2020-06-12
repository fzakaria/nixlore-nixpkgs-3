From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: shellFor with callCabal2nix puts all the package's src into the store instead of just package.yaml
Date: Fri, 12 Jun 2020 18:36:00 +0000
Message-ID: <86775.c643426506@nixpkgs.nixlore.dev>
In-Reply-To: <86775@nixpkgs.nixlore.dev>
References: <86775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86775#issuecomment-643426506
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm what if as a hack we get rid of the special case if the list only contains one element?

The intent of the filtering is so one can make a sell for multiple packages where one is a dependency of the other, without building any of them, but this problem doesn't arise when there is only 1 package.
