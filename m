From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Module system improvements for NixOS as a submodule
Date: Wed, 18 Dec 2019 22:27:24 +0000
Message-ID: <75031.c567240990@nixpkgs.nixlore.dev>
In-Reply-To: <75031@nixpkgs.nixlore.dev>
References: <75031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75031#issuecomment-567240990
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@danbst @Infinisil `specialArgs` is generally not comparable. For example, a `lib` override has functions. I think we can require that they're uniquely defined, somewhat like `readOnly` option values.

`shorthandOnlyDefinesConfig` should probably default to `null` to make it "mergeable" like `uniq`

`pruneSubOptions` should only apply to the modules that are defined in that `submoduleWith` call, which I believe it already does.

Adding `modules` we now have four very different merge strategies, so I don't think there's much value in singling out one of them. By leaving the interface as is, it is consistent with both `evalModules` and `cleanSourceWith`.
