From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/95] canceled
Date: Tue, 28 Jun 2016 09:57:03 +0000
Message-ID: <16567.c229005202@nixpkgs.nixlore.dev>
In-Reply-To: <16567@nixpkgs.nixlore.dev>
References: <16567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16567#issuecomment-229005202
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can try `builtins.parseDrvName` to see how the `name` attribute is interpreted. I'd say portaudio is misnamed.

Ideally, there'd only be one version: the release. If the svn checkout corresponds to a released version, use that. Otherwise, use the ISO-8601 date of the revision. The current policy is to then also embed the vcs in the name, as in `transgui-svn-1970-01-01`. The main point to consider is that tools that operate on names must be able to 1) realize that two names refer to the same package; and 2) sort `new > old` for all versions of that package --- everything else is strictly irrelevant.
