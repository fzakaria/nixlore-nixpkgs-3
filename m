From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nscd: disable by default
Date: Fri, 09 Nov 2018 19:01:04 +0000
Message-ID: <50042.c437461068@nixpkgs.nixlore.dev>
In-Reply-To: <50042@nixpkgs.nixlore.dev>
References: <50042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50042#issuecomment-437461068
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, `nscd` should not be disabled. It's essential on NixOS to ensure that NSS modules work properly (including for 32-bit programs on 64-bit NixOS).

A possible replacement might be `unscd`.
