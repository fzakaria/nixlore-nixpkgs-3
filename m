From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Do not verify SSL peer when fetching sources
Date: Wed, 31 May 2017 14:35:43 +0000
Message-ID: <26273.c305206204@nixpkgs.nixlore.dev>
In-Reply-To: <26273@nixpkgs.nixlore.dev>
References: <26273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26273#issuecomment-305206204
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The question then is which bundle of root certificates do we want to use when fetching? These have to be system-independent, otherwise this would be an impurity (admittedly a minor one).

Why do these have to be system-independent? They're not an impurity by virtue of being fixed output. Also seems like a plausible case for `impureEnvVars`.
