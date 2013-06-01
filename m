From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Improve Qt4 and update QtCreator
Date: Sat, 01 Jun 2013 09:49:30 +0000
Message-ID: <579.c18786423@nixpkgs.nixlore.dev>
In-Reply-To: <579@nixpkgs.nixlore.dev>
References: <579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579#issuecomment-18786423
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, (a complicated separate change) IMO we need to split Qt build, so the things like webkit etc. end up in different store paths. By increasing granularity this way we can save lots of space as:
- packages will only pull the parts they need, and
- if you need extra things like docs, you **only** add docs, not the whole Qt.

Note that most reasonable distros do this splitting. If some app needs all in one folder, there are tools like buildEnv.

I'm still not sure if it should be done via one big build with multiple output store paths, or via separate builds (through calling a generic expression parametrized by what to build).
