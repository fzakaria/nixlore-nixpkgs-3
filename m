From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/modules: decrease mkOptionDefault priority to 1500
Date: Mon, 18 Jun 2018 15:46:53 +0000
Message-ID: <42138.c398100742@nixpkgs.nixlore.dev>
In-Reply-To: <42138@nixpkgs.nixlore.dev>
References: <42138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42138#issuecomment-398100742
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM. Should be pretty safe since priorities between 1002 and 1500 are currently not used in NixOS. 
In theory there's a small risk of breaking existing configs that use such a priority for whatever reason. But I believe that's rather unlikely (why would anyone do that?).
