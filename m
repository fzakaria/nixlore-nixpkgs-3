From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.matplotlib: enable tk backend by default
Date: Mon, 03 Dec 2018 12:55:03 +0000
Message-ID: <51344.c443700480@nixpkgs.nixlore.dev>
In-Reply-To: <51344@nixpkgs.nixlore.dev>
References: <51344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51344#issuecomment-443700480
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think we should enable this back-end. Matplotlib as is can be used for plotting, but just not for interactive plots. If one wants interactive plots, one can choose to override matplotlib, or simply add the dependencies (e.g. `tkinter`) to their Python environment. 

Longer-term we should get rid of the options, and simply have ways of saying how an environment should be extended when a certain option (a back-end) is desired.
