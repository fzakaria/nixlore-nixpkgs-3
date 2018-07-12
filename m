From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sshd: add options for kexAlgorithms, ciphers and MACs
Date: Thu, 12 Jul 2018 12:34:59 +0000
Message-ID: <39232.c404496808@nixpkgs.nixlore.dev>
In-Reply-To: <39232@nixpkgs.nixlore.dev>
References: <39232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39232#issuecomment-404496808
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Instead of having to maintain a list of ciphers, which will be outdated as mentioned by grahamc, why not instead have our default settings *blacklist* the known bad ones using the "-" operator? This way when upstream adds "fancy-new-cipher", it will still be available and we are sure to block the bad ones.
