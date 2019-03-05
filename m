From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Typed `nixpkgs.config` with Gentoo-like use-flags
Date: Tue, 05 Mar 2019 11:26:57 +0000
Message-ID: <56227.c469645415@nixpkgs.nixlore.dev>
In-Reply-To: <56227@nixpkgs.nixlore.dev>
References: <56227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56227#issuecomment-469645415
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Actually, it just struck me that `makeOverridable` can probably be made to work differently altogether. 

How would scope be passed for that approach? Currently scope is embedded into package environment, and only `.override*` can fetch it. Do you mean, `.override` should call `callPackage` to create new scope? Then `callPackage` should be transferred with each derivation, right?
