From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dvtm: allow user configuration
Date: Mon, 27 Jun 2016 20:04:07 +0000
Message-ID: <16560.c228858756@nixpkgs.nixlore.dev>
In-Reply-To: <16560@nixpkgs.nixlore.dev>
References: <16560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16560#issuecomment-228858756
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pkgs.writeText ...` would result in a store path, as would an unquoted relative path to a file (which causes it to be imported into the store).

Anyway, I think doing type dispatch is going too far ... just passing in the config text seems like a simple and intuitive interface for this.
