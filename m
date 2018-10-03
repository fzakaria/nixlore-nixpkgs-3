From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networking: Add an option whether to use a local DNS resolver
Date: Wed, 03 Oct 2018 20:47:29 +0000
Message-ID: <47669.c426796537@nixpkgs.nixlore.dev>
In-Reply-To: <47669@nixpkgs.nixlore.dev>
References: <47669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47669#issuecomment-426796537
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@volth Thanks for the comment, I wasn't aware of that PR :)

> I think, a boolean flag would be not flexible anyway (although it is a step forward compared to current buggy "autodetection" which destroys configured static nameservers overriding them with 127.0.0.1).

Yeah, it wasn't flexible at all, it was mainly intended to disable the autodetection. I also probably missed the `networking.nameservers` option, which is of course way better suited for this. I'll close this PR in favour of yours (unfortunately I can't review it ATM, but I'll keep it in mind, I hope we can merge it soon).
