From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Merging JupyterWith in Nixpkgs
Date: Mon, 10 Feb 2020 13:57:40 +0000
Message-ID: <79703.c584134603@nixpkgs.nixlore.dev>
In-Reply-To: <79703@nixpkgs.nixlore.dev>
References: <79703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79703#issuecomment-584134603
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. Yes, it's the correct folder. Do check what is there already, we should not be providing multiple implementations of the same or similar functionality. cc @aborsu
2. This is tricky. I imagine you need to override the sub packages sets for which kernels exist. Those typically provide functionality for overriding.
3. That could go in the `jupyter` folder, just make sure you use tiny notebooks (also no generated output).
