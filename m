From: "spacekitteh" <spacekitteh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Boot failing since update to linux-4.8 with grsecurity
Date: Thu, 17 Nov 2016 12:12:48 +0000
Message-ID: <20490.c261231951@nixpkgs.nixlore.dev>
In-Reply-To: <20490@nixpkgs.nixlore.dev>
References: <20490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20490#issuecomment-261231951
X-GitHub-Login: spacekitteh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn't this override grsec's kernelExtraConfig, rather than merging?

`stdenv = pkgs.stdenv // {
                                platform = pkgs.stdenv.platform // {
                                        kernelExtraConfig =...`
