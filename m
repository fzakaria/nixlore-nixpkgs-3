From: "dhl" <dhl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aws-sam-cli: disable telemetry
Date: Tue, 11 Feb 2020 13:03:31 +0000
Message-ID: <79478.c584624197@nixpkgs.nixlore.dev>
In-Reply-To: <79478@nixpkgs.nixlore.dev>
References: <79478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79478#issuecomment-584624197
X-GitHub-Login: dhl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @stefano-m, sorry for the delay in getting back to you.

Personally, I am okay with disabling telemetry by default (and thanks for being privacy-conscious!). I gave this a bit more thought and felt that by generating a wrapper around `sam`, it actually removes user's ability to opt into using telemetry, if they need that for whatever reason.

Can we generate the wrapper conditionally, so user's can actually override the default and opt in?
