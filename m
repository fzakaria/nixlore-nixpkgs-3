From: "FlorentBecker" <FlorentBecker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Eliom 6 and various OCaml package updates
Date: Sun, 18 Dec 2016 14:57:46 +0000
Message-ID: <21261.c267825725@nixpkgs.nixlore.dev>
In-Reply-To: <21261@nixpkgs.nixlore.dev>
References: <21261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21261#issuecomment-267825725
X-GitHub-Login: FlorentBecker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, this breaks (at least) eliom with ocaml-4.02 and 4.03. 

With 4.03, sexplib does not build (and is now a dependency of eliom); sexplib needs version 
113.33.00+4.03 on 4.03.

With 4.02 (and presumably 4.03), camlp4 is still needed as a dependency. Can you restore that dependency (as well as camlp4.patch) in a followup?
