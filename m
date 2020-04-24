From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] zrythm: init at 0.8.252
Date: Fri, 24 Apr 2020 08:33:34 +0000
Message-ID: <85553.c618880833@nixpkgs.nixlore.dev>
In-Reply-To: <85553@nixpkgs.nixlore.dev>
References: <85553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85553#issuecomment-618880833
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`patchShebangs` only works on executable files so you might need to `chmod +x` it before.

Also it should be done in `postPatch` to avoid conflicts in case `patches` will ever affect the file.
