From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] home-assistant: 0.91.4 -> 0.92.2
Date: Fri, 03 May 2019 14:21:26 +0000
Message-ID: <60217.c489112188@nixpkgs.nixlore.dev>
In-Reply-To: <60217@nixpkgs.nixlore.dev>
References: <60217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60217#issuecomment-489112188
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The nixpkgs version used to build your *system*, not the one Home Assistant is built from, must include the patch. That's because it's the NixOS module's task to detect the used components.
Maybe we could change this so that the package is passed `autoExtraComponents` and `config`.
