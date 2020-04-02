From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Why does `location.provider` exist?
Date: Thu, 02 Apr 2020 08:48:34 +0000
Message-ID: <84013.c607710492@nixpkgs.nixlore.dev>
In-Reply-To: <84013@nixpkgs.nixlore.dev>
References: <84013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84013#issuecomment-607710492
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

could be re-written as:
```nix
 providerString = if !services.geoclue2.enable
   then "${toString lcfg.latitude}:${toString lcfg.longitude}" 
   else "geoclue2";
```
