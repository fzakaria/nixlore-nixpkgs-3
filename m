From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: remove redundant services.dovecot2.package option
Date: Thu, 05 May 2016 20:55:47 +0000
Message-ID: <14898.c217277422@nixpkgs.nixlore.dev>
In-Reply-To: <14898@nixpkgs.nixlore.dev>
References: <14898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14898#issuecomment-217277422
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's close this issue. Having a package option for service modules is a good practice and not strictly equivalent to defining an override in the pkgs. If I want to run dovecot from unstable I might have a locally-defined package and I can easily set it on the module instead of doing an override. That way I don't have to worry that other packages might break because they are now using the unstable version.
