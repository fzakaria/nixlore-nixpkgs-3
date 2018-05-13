From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.kernel: config: fix DEBUG_INFO setting
Date: Sun, 13 May 2018 12:12:52 +0000
Message-ID: <40419.c388622404@nixpkgs.nixlore.dev>
In-Reply-To: <40419@nixpkgs.nixlore.dev>
References: <40419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40419#issuecomment-388622404
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> OOC, why the `features.debug or false`; isn't the `or false` unnecessary?

Removing that will cause it to fail to evaluate because nothing sets this option by default. All other references to `features` do the same.
