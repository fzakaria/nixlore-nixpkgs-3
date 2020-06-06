From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud doesn't create the needed groups
Date: Sat, 06 Jun 2020 19:18:45 +0000
Message-ID: <48881.c640106244@nixpkgs.nixlore.dev>
In-Reply-To: <48881@nixpkgs.nixlore.dev>
References: <48881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48881#issuecomment-640106244
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The universal web service idea is tracked in https://github.com/NixOS/nixpkgs/issues/22067, I think we should move the discussion around that into this.

As nextcloud currently doesn't really work without nginx, we should probably just flip the default of `services.nextcloud.nginx.enable` to true, and update the option description to say it's currently not really possible to do it differently, so people will know they might run into problems when still disabling it. WDYT?
