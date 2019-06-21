From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchers: use a meaningful name
Date: Fri, 21 Jun 2019 07:43:00 +0000
Message-ID: <63596.c504327088@nixpkgs.nixlore.dev>
In-Reply-To: <63596@nixpkgs.nixlore.dev>
References: <63596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63596#issuecomment-504327088
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks good. I think there was the idea that upstream repo names sometimes change (which causes a rebuild if the repo name is included into the source derivation name). Should we check how often this happens in practice in Nixpkgs?

For me it looks like a no-brainer, but there is indeed a small risk. This risk is mostly alleviated by the hydra cache, so that the name will only really need to change when version changes, and in that case you should exêct changes in the sources themselves.
