From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fetchurl: add code to clean changing stuff from patches
Date: Thu, 08 May 2014 11:27:25 +0000
Message-ID: <2570.c42539214@nixpkgs.nixlore.dev>
In-Reply-To: <2570@nixpkgs.nixlore.dev>
References: <2570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2570#issuecomment-42539214
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think fetchurl should do this, because it's pretty ad-hoc for a specific type of file. I think a better idea is to add a hook to fetchurl, so that you can define a cleanupPatch function on top of fetchurl. I've actually been thinking about adding such a hook to deal with Github zip files that are not constant.
