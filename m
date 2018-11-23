From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Matplotlib 2.2.3 fails to launch a plot window, under SageMath 8.4
Date: Fri, 23 Nov 2018 23:04:54 +0000
Message-ID: <50959.c441327767@nixpkgs.nixlore.dev>
In-Reply-To: <50959@nixpkgs.nixlore.dev>
References: <50959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50959#issuecomment-441327767
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My understanding is that there are two problems here:
* matplotlib is a lib but requires a specific runtime environment (environment variables for the chosen backend), a bit like libsane, which depends on LD_LIBRARY_PATH. The naive solution would be to wrap all dependent packages, with `wrapGappsHook` for example.
* The required environment variables depend on the backend chosen by the user. My impression is that most packages in nixpkgs come with all their optional dependencies included by default, but here I am afraid having matplotlib depend on qt, gtk, tk and others at the same time might be too much.
