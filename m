From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] inkscape: 0.92.5 -> 1.0
Date: Tue, 05 May 2020 08:56:17 +0000
Message-ID: <85169.c623937760@nixpkgs.nixlore.dev>
In-Reply-To: <85169@nixpkgs.nixlore.dev>
References: <85169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85169#issuecomment-623937760
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Breaking CLI is a major bummer. What we can do is the following:

1. build inkscape 0.92.5 without gui as a new derivation `inkscape_cli`
2. require `inkscape_cli` instead of `inkscape` in packages that use inkscape as a CLI tool
3. `inkscape` derivation will be the latest 1.0

What do you think @jtojnar?
