From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] WIP: splitting packages into multiple outputs
Date: Mon, 07 Dec 2015 07:55:04 +0000
Message-ID: <7701.c162440750@nixpkgs.nixlore.dev>
In-Reply-To: <7701@nixpkgs.nixlore.dev>
References: <7701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7701#issuecomment-162440750
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, yes. I'm uncertain how to handle this. Making closure-size work well with 4.9 might need backporting of some changes we've done for 5.

We might roll a separate branch for gcc-5, but I don't really see anyone interested in gcc-5 upgrade and Hydra is overloaded as it is now. (Bundling mass rebuilds together helps with time, and Hydra even has problems with drive size.)
