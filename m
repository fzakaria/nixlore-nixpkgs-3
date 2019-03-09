From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Typed `nixpkgs.config` with Gentoo-like use-flags
Date: Sat, 09 Mar 2019 14:43:22 +0000
Message-ID: <56227.c471183733@nixpkgs.nixlore.dev>
In-Reply-To: <56227@nixpkgs.nixlore.dev>
References: <56227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56227#issuecomment-471183733
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Infinisil I doubt this PR will be merged fully, so let's take good parts of it.

The reasoning to insert module system for `config` is because this is exactly what module system was designed for - config specification. We've lived long time with ad-hoc, simple attrset as config, and accumulated lots of ad-hoc (seemingly) config options. With this change we will start treating nixpkgs config more seriously, eventually even generate docs from it's specification.

The only downside is small runtime penalty, however it is small. Config can handle ~50 options without noticeable slowdown.

Feel free to revert that. In my opinion it is improvement.
