From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Typed `nixpkgs.config` with Gentoo-like use-flags
Date: Tue, 05 Mar 2019 02:38:12 +0000
Message-ID: <56227.c469512261@nixpkgs.nixlore.dev>
In-Reply-To: <56227@nixpkgs.nixlore.dev>
References: <56227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56227#issuecomment-469512261
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@danbst 
> - I'm also -1  on extra attribute. It isn't used in module system, hence it is of suspicious need. After you evalModules-ed, you can builtins.intersectAttrs config.use configEval.use to get original option definitions. Or am I missing something here?
> - and the minor: the scope override feature can be extracted as patch and merged fast, as it isn't controversial

The scope override thing (`extraScope`) *is* what the `extra` attribute is for! Or did I misunderstand you?
