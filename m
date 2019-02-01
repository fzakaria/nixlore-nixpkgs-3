From: "saulshanabrook" <saulshanabrook@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] jupyter editor including extensions
Date: Fri, 01 Feb 2019 20:53:24 +0000
Message-ID: <50858.c459864073@nixpkgs.nixlore.dev>
In-Reply-To: <50858@nixpkgs.nixlore.dev>
References: <50858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50858#issuecomment-459864073
X-GitHub-Login: saulshanabrook
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey all, I work on JupyterLab and wanted to chime in here. You both seem to understand the situation pretty well.

> This means that a unique yarn install build is needed for every subset of packages a user wants of the jupyterlab extension ecosystem. @MMesch does this state the hard part of the problem?

Exactly. Every combination of package versions and JupyterLab versions requires a new build and they are not composable. What I mean is that you can't build a package with a certain version of jupyterlab and somehow combine that with building another package with that some version of jupyterlab. The only way to combine it is to install both extensions and run build.

We have many related issues open around this topic, but I think the most relevent is https://github.com/jupyterlab/jupyterlab/issues/5672 "Create and install extensions without Webpack".

The TLDR is that when we install multiple extensions we de-duplicate and flatten the resulting dependency tree and then build that all together into one output. This means changing one extension requires rebuilding everything.

If anyone wants to put cycles towards fixing that in core, or wants to explore that space, I will happily help them get up to speed on that and work with them.
