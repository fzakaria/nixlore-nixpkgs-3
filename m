From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Docker service is absent from nixpkgs?
Date: Wed, 22 Jun 2016 17:20:48 +0000
Message-ID: <16427.c227815172@nixpkgs.nixlore.dev>
In-Reply-To: <16427@nixpkgs.nixlore.dev>
References: <16427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16427#issuecomment-227815172
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you didn't enable docker, the service file won't be installed; only certain upstream systemd units are installed unconditionally. Generally, you'll need to look for a module that provides the service you want and enable that. You can usually find the relevant module by searching for the service/daemon by name at https://nixos.org/nixos/options.html. In the case of docker, it is somewhat unfortunate that the result you want is on the second page of search results, but I believe the lookup result is simply alphabetized, so that's as good as it gets.
