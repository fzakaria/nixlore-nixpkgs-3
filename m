From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Resurrect Nix Darwin sandbox
Date: Fri, 08 Sep 2017 15:16:47 +0000
Message-ID: <29087.c328132204@nixpkgs.nixlore.dev>
In-Reply-To: <29087@nixpkgs.nixlore.dev>
References: <29087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29087#issuecomment-328132204
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hydra doesn't really have a way to enable sandboxing per jobset, since that's determined by the configuration of the individual builders. A hacky way would be to set `requiredSystemFeature = ["sandbox"]` and then reserve a Mac builder for doing sandbox builds.
