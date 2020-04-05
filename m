From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud: rebuild does not change adminpass
Date: Sun, 05 Apr 2020 10:45:18 +0000
Message-ID: <84256.c609396093@nixpkgs.nixlore.dev>
In-Reply-To: <84256@nixpkgs.nixlore.dev>
References: <84256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84256#issuecomment-609396093
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We really shouldn't interpolate the password into the nix store, like we currently do, but have the script read the password from there at runtime, and change the option to `adminpassFile` (or `initialAdminpassFile`, depending on @scaredmushroom's test results)
