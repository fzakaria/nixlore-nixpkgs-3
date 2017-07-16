From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Improved makeOverridable
Date: Sun, 16 Jul 2017 21:47:46 +0000
Message-ID: <27319.c315639577@nixpkgs.nixlore.dev>
In-Reply-To: <27319@nixpkgs.nixlore.dev>
References: <27319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27319#issuecomment-315639577
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 It's unclear to me what exactly that grammar means and what exactly you're proposing. My intuition around this `makeOverridable` stuff is centered around functions: `args -> val`. The goal is to put both the arguments and the output value into a context where they can both be observed and changed arbitrarily together. The important semantic is that the fixed point begins with `val = f self.args`. Your grammar only seems to talk about `args`?
