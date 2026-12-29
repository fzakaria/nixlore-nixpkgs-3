From: "smaret" <smaret@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geos: 3.14.1 -> 3.15.1
Date: Tue, 29 Dec 2026 17:52:51 +0000
Message-ID: <572832.rc5089186485@nixpkgs.nixlore.dev>
In-Reply-To: <572832.patch.17392492cbf5@nixpkgs.nixlore.dev>
References: <572832@nixpkgs.nixlore.dev> <572832.patch.17392492cbf5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572832#discussion_r5089186485
X-GitHub-Login: smaret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/geos/package.nix b/pkgs/by-name/ge/geos/package.nix

```suggestion
  # unit-geom-Envelope test expects FE_INVALID to be raised, which does not                                                                                      
  # happen on aarch64-darwin:                                                                                                                                    
  # https://github.com/libgeos/geos/issues/1235                                                                                                                  
  ctestFlags = lib.optionals (stdenv.hostPlatform.isAarch64 && stdenv.hostPlatform.isDarwin) [                                                                   
    "--exclude-regex=unit-geom-Envelope"                                                                                                                         
  ];
