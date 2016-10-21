From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] setup.sh: substitute uses only valid bash names
Date: Fri, 21 Oct 2016 15:40:23 +0000
Message-ID: <14907.c255411481@nixpkgs.nixlore.dev>
In-Reply-To: <14907@nixpkgs.nixlore.dev>
References: <14907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14907#issuecomment-255411481
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@copumpkin: it's a false positive. The problem is that the string is in a multi-line variable (a build phase) and `env` separates the listing by newlines. As seen above, I wanted to fix that by using `env -0` but that didn't work out as the parameter wasn't supported early in bootstrap (for Darwin, IIRC).
