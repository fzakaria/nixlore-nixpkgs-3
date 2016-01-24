From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] WIP: splitting packages into multiple outputs
Date: Sun, 24 Jan 2016 07:17:03 +0000
Message-ID: <7701.c174262195@nixpkgs.nixlore.dev>
In-Reply-To: <7701@nixpkgs.nixlore.dev>
References: <7701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7701#issuecomment-174262195
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think `/bin` is the most common reference. Instead I was thinking of making `${pkgs.foo}` refer to derivation that symlinks all outputs, and build inputs would (still) be auto-selecting the first output. It would mean that "safety" would get precedence before closure size reduction. (EDITed to explain more clearly.)
