From: "stites" <stites@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pytorch: 1.0.0 -> 1.2.0
Date: Mon, 07 Oct 2019 19:54:56 +0000
Message-ID: <65041.c539177006@nixpkgs.nixlore.dev>
In-Reply-To: <65041@nixpkgs.nixlore.dev>
References: <65041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65041#issuecomment-539177006
X-GitHub-Login: stites
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I do recall pytorch doesn't play nice with cuda 9.2 and only added support for it much later (and after cuda-10). I would have thought that these issues were fixed, however.

I can change make this change, but because cuda 9.2 is the default of nixos I am concerned that defaulting support to 10.0 might have adverse effects. Can someone deeper into nix-gpu knowledge comment on this? Another alternative is to add a new `pytorchWithCuda_10` script and mark `pytorchWithCuda` as broken (but keep it around for bookkeeping). Thoughts?
