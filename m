From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] wrapPythonProgram: use site.addsitedir instead of PYTHONPATH
Date: Mon, 15 Aug 2016 10:19:56 +0000
Message-ID: <17749.c239771508@nixpkgs.nixlore.dev>
In-Reply-To: <17749@nixpkgs.nixlore.dev>
References: <17749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17749#issuecomment-239771508
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I got it now -- yes, it would help. BTW this patch can be a small preparation step -- if anything relies on prefixing `PYTHONPATH` it would not work with your idea easily, and others who set it can be probably converted into `buildEnv` much more straightforwardly. This patch would force us to fix the first cases, if any.

EDIT: after more thoughts -- nah, it wouldn't, only a sub-case of people setting `PYTHONPATH` before running wrapped Python binaries.
