From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildLayeredImage: Allow empty store, no paths to add
Date: Wed, 04 Mar 2020 18:14:25 +0000
Message-ID: <80921.c594720385@nixpkgs.nixlore.dev>
In-Reply-To: <80921@nixpkgs.nixlore.dev>
References: <80921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80921#issuecomment-594720385
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GrahamcOfBorg test docker-tools

I'm surprised by the timeout. Output seems to have stopped around here https://github.com/NixOS/nixpkgs/pull/80921/files#diff-1635c3330be60719346294be6c07f88fR153

The preceding test produced output and it should return immediately. 
I've tested this locally. `(exec -a custom-true busybox) |& grep custom-true` and `docker run --rm no-store-paths:latest custom-true |& grep custom-true` return immediately. Local testing was on 19.09 though.
