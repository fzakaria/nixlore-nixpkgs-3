From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Freeform modules
Date: Tue, 17 Mar 2020 14:48:35 +0000
Message-ID: <82743.c600112325@nixpkgs.nixlore.dev>
In-Reply-To: <82743@nixpkgs.nixlore.dev>
References: <82743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82743#issuecomment-600112325
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think `attrValueType` is necessary if you merge in one go at the root of the submodule and then `recursiveUpdate` the unstructured values back into `config`.
This puts less burden on the types and, if we don't hardcode `recursiveUpdate`, it allows the module author to keep the unstructured attributes separate if desired.
