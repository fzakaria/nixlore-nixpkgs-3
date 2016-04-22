From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: remove redundant services.dovecot2.package option
Date: Fri, 22 Apr 2016 20:04:02 +0000
Message-ID: <14898.c213571203@nixpkgs.nixlore.dev>
In-Reply-To: <14898@nixpkgs.nixlore.dev>
References: <14898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14898#issuecomment-213571203
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure if this way (replacing `services.foo.package` -> `packageOverrides`) is the better one to go. Consider e.g. PostgreSQL where the same package provides a client library as well - with this approach fixing the version of the PostgreSQL server causes recompile of some applications for no good reason.

Also doing the package selection in the service allows the default to be chosen according to e.g. `system.stateVersion` - that is not possible with the `packageOverrides` way since there is no access to the NixOS module system.
