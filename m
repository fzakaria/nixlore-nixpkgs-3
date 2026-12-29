From: "tomhesse" <tomhesse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sonarr, radarr, prowlarr: let Nix handle updates
Date: Tue, 29 Dec 2026 20:32:15 +0000
Message-ID: <604374.c8198996084@nixpkgs.nixlore.dev>
In-Reply-To: <604374@nixpkgs.nixlore.dev>
References: <604374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604374#issuecomment-8198996084
X-GitHub-Login: tomhesse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Tested and this PR sets everything to "External" for me. The module can already set `UPDATE__MECHANISM=external` but *arr apps ignore it due to requiring a case-sensitive "External". It's a bug for sure, but not sure what should happen to that variable when this lands.

Thanks for testing. I think keeping the variable as is for now and fixing the casing in a follow-up PR would be the best solution. When `package_info` is in place, the default `external` is redundant. It might even be a good idea to drop the `builtIn` value as this never worked on Nix-based systems because of the read-only store. The follow-up could make the option default to `null`.
