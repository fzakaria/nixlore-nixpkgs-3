From: "michaelpj" <michaelpj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nerdfonts: expand capabilities
Date: Wed, 01 Apr 2020 08:35:13 +0000
Message-ID: <83174.c607113084@nixpkgs.nixlore.dev>
In-Reply-To: <83174@nixpkgs.nixlore.dev>
References: <83174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83174#issuecomment-607113084
X-GitHub-Login: michaelpj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps I'm missing something, but *why* should the nerdfonts derivation be responsible for patching *other* fonts? It seems very indirect to get a font from somewhere else and then pass it through the derivation for an unrelated font set to patch it. Perhaps you want something like a `fontforge` patching setup hook that you can add to derivations that need it?
